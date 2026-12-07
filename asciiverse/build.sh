#!/bin/sh
# Builds csakura into out/. The compiler and curses library come from the
# environment, so one script serves every target (see
# .github/workflows/release.yml):
#
#   asciiverse/build.sh                                              # Linux
#   LIBS=-lncursesw LDFLAGS="-static -s" asciiverse/build.sh         # Alpine, static
#   LIBS=-lncurses asciiverse/build.sh                               # macOS
#   CC=x86_64-w64-mingw32-gcc CFLAGS="-O2 -Iasciiverse/win32 -I$PDC -DPDC_WIDE -DPDC_FORCE_UTF8" \
#     LIBS="$PDC/wincon/pdcurses.a -lwinmm" LDFLAGS="-static -s" EXE=.exe asciiverse/build.sh
#
# PDC is PDCursesMod, built wide (see the workflow): its 64-bit chtypes carry
# the 400-odd colour pairs detail mode needs, which PDCurses 3.9 cannot.
set -eu
cd "$(dirname "$0")/.."
CC="${CC:-cc}"
CFLAGS="${CFLAGS:--O2}"
LDFLAGS="${LDFLAGS:-}"
LIBS="${LIBS:-$(pkg-config --libs ncursesw 2>/dev/null || echo -lncursesw)}"
EXE="${EXE:-}"
mkdir -p out
$CC -std=c99 $CFLAGS -Wall -Wextra src/csakura.c $LDFLAGS $LIBS -lm -o "out/csakura$EXE"
echo "built csakura$EXE"
