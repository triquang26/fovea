#!/bin/bash
# Installs Fovea: downloads the latest release, checks it, and puts Fovea.app in Applications.
set -euo pipefail
REPO="https://github.com/triquang26/fovea/releases/latest/download"
[ "$(uname -s)" = "Darwin" ] && [ "$(uname -m)" = "arm64" ] || { echo "Fovea needs a Mac with Apple silicon."; exit 1; }
[ "$(sw_vers -productVersion | cut -d. -f1)" -ge 13 ] || { echo "Fovea needs macOS 13 or later."; exit 1; }
if pgrep -x Fovea >/dev/null; then echo "Quit Fovea first, then run this again."; exit 1; fi
DEST=/Applications; [ -w "$DEST" ] || { DEST="$HOME/Applications"; mkdir -p "$DEST"; }
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
echo "Downloading Fovea…"
curl -fL --progress-bar -o "$TMP/Fovea.zip" "$REPO/Fovea.zip"
curl -fsSL -o "$TMP/Fovea.zip.sha256" "$REPO/Fovea.zip.sha256"
[ "$(shasum -a 256 "$TMP/Fovea.zip" | cut -d' ' -f1)" = "$(cut -d' ' -f1 "$TMP/Fovea.zip.sha256")" ] || { echo "The download is damaged. Try again."; exit 1; }
ditto -x -k "$TMP/Fovea.zip" "$TMP/app"
codesign --verify --deep --strict "$TMP/app/Fovea.app"
if [ -e "$DEST/Fovea.app" ]; then
  ID="$(defaults read "$DEST/Fovea.app/Contents/Info" CFBundleIdentifier 2>/dev/null || true)"
  [ "$ID" = "io.github.triquang26.fovea" ] || { echo "There is another Fovea.app in $DEST. Move it away first."; exit 1; }
  mv "$DEST/Fovea.app" "$TMP/old"
fi
ditto "$TMP/app/Fovea.app" "$DEST/Fovea.app"
echo "Fovea is in $DEST."
open "$DEST/Fovea.app"
