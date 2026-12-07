#!/bin/sh
# Packs the build into dist/csakura-<target>.tar.gz (.zip for Windows) for
# av: the binary at the top beside README, LICENSE and PATCHES.md.
#
#   asciiverse/package.sh x86_64-unknown-linux-musl
set -eu
cd "$(dirname "$0")/.."
target="$1"
case "$target" in *windows*) exe=.exe ;; *) exe= ;; esac
stage=stage/csakura
rm -rf "$stage" && mkdir -p "$stage" dist
cp "out/csakura$exe" README.md LICENSE PATCHES.md "$stage/"
if [ -n "$exe" ]; then
  (cd "$stage" && zip -qr "../../dist/csakura-$target.zip" .)
else
  tar -czf "dist/csakura-$target.tar.gz" -C "$stage" .
fi
ls dist
