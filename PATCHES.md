# Changes from upstream

This is the Asciiverse packaging of [csakura](https://github.com/realstrawhat/csakura)
by Kodi Alex (realstrawhat): a cherry tree in blossom, grown afresh every
run, shedding petals on a wandering wind (C99, ncurses). Upstream is the
`upstream` remote; the `asciiverse` branch carries the changes below. MIT
License (`LICENSE`), like the original.

Built from upstream `main` at `aef48b5` (2026-10-12, "3.0.0 packages"),
which is the v3.0.0 tag (`880bff6`) plus packaging files (PKGBUILD,
.SRCINFO, the Homebrew formula); `src/csakura.c` is the same as at v3.0.0.
So the version here is 3.0.0+20261012. The `web/` page, `flake.nix`, the
AUR and Homebrew files stay as upstream has them; only the terminal
program is built.

## Code (`src/csakura.c`)

- **Detail mode in its real colours.** Detail mode uses about 400 colour
  pairs (pair 152 up), but drew each cell with `attron(COLOR_PAIR(pair))`,
  and `COLOR_PAIR()` keeps only the low 8 bits of the pair. Every half
  block came out in one of the cell tree's pairs instead: a pink trunk, the
  grass in blossom colours (seen in a tmux capture: the trunk drawn as
  `38;5;168` on `48;5;212` instead of the bark tones 52, 94 and 137). It now
  sets the pair with `attr_set(A_NORMAL, pair, NULL)`, which takes the
  whole pair number, and the trunk is bark brown. Worth offering upstream.
- **Esc quits at once.** ncurses waits a second after Esc for the rest of
  an escape sequence; Esc took 1.05 s to quit. `set_escdelay(25)` makes it
  immediate (ncurses only).
- **SIGHUP quits like q.** A closed terminal killed csakura by its signal
  (exit 129) with the tty left in raw mode; SIGHUP now ends the loop and
  calls `endwin()`, as SIGINT and SIGTERM already did.
- **Ctrl+C as a key** (3) quits too, for Windows consoles, where it
  reaches the program as a keypress rather than a signal.

Upstream already quit on q, Q and Esc, restored the terminal on Ctrl+C and
SIGTERM, and regrew the tree on a resize.

## Windows

Built with MinGW against wide PDCursesMod 4.5.4 (wincon). PDCursesMod's
64-bit chtypes carry the 400-odd colour pairs detail mode needs; PDCurses
3.9, which cbonsai uses, has 256. `getopt.h`, `unistd.h` and `signal()` all
come with MinGW, so the only stand-in is `asciiverse/win32/ncurses.h`,
which includes PDCursesMod's `curses.h`. Built by the release workflow.

## Packaging

- `asciiverse/build.sh` and `asciiverse/package.sh` build and pack one
  target; the compiler and curses library come from the environment.
- `.github/workflows/release.yml`: av archives for Linux (static musl,
  x86-64 and ARM64), macOS (x86-64 on macos-15-intel, ARM64 on macos-15,
  ncurses 6.5 built static with extended colours, reading the system's
  terminfo) and Windows (x86-64, PDCursesMod), plus SHA256SUMS. It runs on
  our tags only (`*-av.*`).
- Upstream's `traffic` workflow (clone counts for its README badge) is
  removed: it needs upstream's token and has nothing to count here.
- `asciiverse/record-preview.sh` records `asciiverse/csakura.cast`, the
  catalog preview: 30 seconds of `csakura -d` at 100x30, the somei-yoshino,
  the bush form, the weeping cherry, a regrow, the rose palette and a rising
  wind, keys sent through tmux, capped at 20 fps by
  `asciiverse/cast-cap-fps.py` (from demos/calm).
- README.md: a short note on playing it with av at the top; the original
  text follows unchanged.

av starts csakura as `csakura -d -s random`: detail mode, because the
half-block tree has real branches and bark, clustered blossom and petals
falling half a cell at a time, where the cell tree is a block of glyphs;
and a random form, so each start (and each `r`) brings a yoshino, a bush
or a weeping cherry, instead of always the yoshino.

## Checked

- Linux, native (ncurses 6.5) and static (Alpine 3.22) builds at 100x30
  and 200x60 under TERM xterm-256color, tmux-256color, screen, linux and
  xterm: q, Q, Esc, Ctrl+C, SIGTERM and SIGHUP each quit within 0.1 s with
  exit status 0 and the tty back in canonical mode; r, s, d and c checked
  on screen, the other keys (C, a, t, p, P, w, W, +, -) sent in the
  sanitizer run below.
- An ASan and UBSan build, in six option sets (plain, `-d`, `-d -s
  shidare`, `-s bush -a`, `-t -c ink`, `-d -s random -p 10 -w 10`), resized
  through 80x24, 60x20, 40x12, 30x8, 20x6, 10x4, 3x2, 1x1, 2x1, 1x3, 200x60
  and back to 100x30 with r, d and s at each size: clean.
- About 2% of one core at 200x60 in detail mode, 20 fps.
- macOS and Windows: built by the release workflow, not run here.

## Windows ARM64

- v3.0.0+20261012-av.2 adds a native Windows ARM64 build (aarch64-pc-windows-gnu),
  cross-built like the x64 one, with llvm-mingw 20261202 (pinned by
  sha256) in place of apt's MinGW-w64; no source change.
- macOS archives in v3.0.0+20261012-av.2 are carried over unchanged from v3.0.0+20261012-av.1 (Mac
  runners oversubscribed; no Mac-side change).
