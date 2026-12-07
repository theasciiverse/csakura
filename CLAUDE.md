# csakura (Asciiverse packaging)

Kodi Alex's (realstrawhat) cherry tree in blossom with falling petals (one
C99 file, `src/csakura.c`, ncurses, MIT), packaged for the Asciiverse
catalog as a demo (kind `art`, id `csakura`). Not our code: keep changes
small, list every one in `PATCHES.md`, and offer fixes upstream (the
detail-mode colour pair fix especially).

- Remotes: `upstream` is github.com/realstrawhat/csakura (branch `main`;
  its `traffic-data` branch is only clone counts), `origin` is
  github.com/theasciiverse/csakura.
- Branch `asciiverse` = upstream main plus our commits. Upstream is very
  active: merge its main, note the commit in `PATCHES.md`, and tag
  `v<version>+<date of upstream's last commit>-av.<n>` (first
  `v3.0.0+20261012-av.1`); the workflow runs on `*-av.*` tags.
- av starts it as `csakura -d -s random`; q, Esc and Ctrl+C quit.
- Local build: `make` (upstream's Makefile) or `asciiverse/build.sh`.
  Static: `docker run --rm -v "$PWD":/src -w /src alpine:3.22 sh -c 'apk
  add build-base ncurses-dev ncurses-static && LIBS=-lncursesw
  LDFLAGS="-static -s" asciiverse/build.sh'`, best in a copy of the tree,
  since the container writes root-owned files.
- Windows: MinGW + PDCursesMod in the release workflow only.
- Preview: `asciiverse/record-preview.sh out/csakura asciiverse/csakura.cast`
  (needs tmux, asciinema 3 and uv).
