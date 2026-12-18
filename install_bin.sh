#!/usr/bin/env bash
# Link every script in bin/ into ~/.local/bin (macOS + Linux, no Homebrew needed).
# Re-run after pulling to pick up new scripts. Safe to run repeatedly.
set -eu

REPO=$(cd "$(dirname "$0")" && pwd)
DEST="$HOME/.local/bin"
mkdir -p "$DEST"

for src in "$REPO"/bin/*; do
  [ -f "$src" ] || continue
  name=$(basename "$src")
  chmod +x "$src"
  if [ -e "$DEST/$name" ] && [ ! -L "$DEST/$name" ]; then
    echo "skip  $name — $DEST/$name exists and is not a symlink"
    continue
  fi
  ln -sfn "$src" "$DEST/$name"
  echo "link  $DEST/$name -> $src"
done

case ":$PATH:" in
  *":$DEST:"*) ;;
  *) echo
     echo "note: $DEST is not on PATH. Add this to your shell rc (zshrc in this repo already does):"
     echo "  export PATH=\"\$HOME/.local/bin:\$PATH\"" ;;
esac
