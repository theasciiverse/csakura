#!/bin/sh
# Records the catalog preview at 100x30 (hub/RECORDING.md): csakura as av
# starts it, in detail mode, with keys sent through tmux: the somei-yoshino,
# then the full-bloom bush, the weeping shidare, a regrow, a change of
# palette and a gust of wind. Ended by SIGTERM, then capped at 20 fps. Needs
# tmux, asciinema 3 and uv (for pyte).
#
#   asciiverse/record-preview.sh out/csakura asciiverse/csakura.cast [seconds]
set -eu
binary=$(cd "$(dirname "$1")" && pwd)/$(basename "$1")
out=$(pwd)/$2
seconds=${3:-30}
here=$(cd "$(dirname "$0")" && pwd)
home=$(mktemp -d)
session=csakura-preview-$$
tmux="tmux -L $session"
trap '$tmux kill-server 2>/dev/null; rm -rf "$home"' EXIT
mkdir "$home/bin" && cp "$binary" "$home/bin/csakura"
cd "$home"  # nothing in the recording names a local path
$tmux new-session -d -s "$session" -x 100 -y 30 -c "$home" \
  "HOME='$home' PATH='$home/bin:$PATH' TERM=xterm-256color LANG=C.UTF-8 \
   asciinema rec --overwrite -q --window-size 100x30 --idle-time-limit 2 \
   --capture-env TERM,LANG --title csakura \
   --command 'timeout --foreground -s TERM $seconds csakura -d' '$home/raw.cast'"
key() { sleep "$1"; $tmux send-keys -t "$session" "$2"; }
key 7 s       # bush: the crown closed into one cloud of blossom
key 6 s       # shidare: the weeping cherry, its strands nearly to the ground
key 5 r       # another weeping cherry, grown anew
key 4 c       # rose
key 0.1 W     # the wind drops...
key 3 w       # ...and picks up
key 0.1 w
key 0.1 w
key 0.1 p
key 0.1 p
while $tmux has-session -t "$session" 2>/dev/null; do sleep 0.5; done  # asciinema ends with the timeout
sleep 1
uv run -q --with pyte python -I "$here/cast-cap-fps.py" "$home/raw.cast" "$out" 20
