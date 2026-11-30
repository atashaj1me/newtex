#!/usr/bin/env bash
# Install newtex for the current user:
#   ~/.local/bin/newtex            the CLI
#   ~/.local/share/newtex/         classes, macros, logos, templates (copied)
#   ~/.config/newtex/config        author defaults (kept if it already exists)
# Re-run after editing anything under share/ to deploy the change;
# then `newtex update <project>` refreshes a project's vendored style/.
set -euo pipefail
SRC="$(cd "$(dirname "$0")" && pwd)"
BIN="$HOME/.local/bin"
SHARE="$HOME/.local/share/newtex"
CONF="$HOME/.config/newtex"

mkdir -p "$BIN" "$CONF"
rm -rf "$SHARE"
mkdir -p "$SHARE"
cp -R "$SRC/share/." "$SHARE/"
cp "$SRC/bin/newtex" "$BIN/newtex"
chmod +x "$BIN/newtex"

if [[ -f $CONF/config ]]; then
  echo "Kept existing $CONF/config"
else
  cp "$SRC/config.example" "$CONF/config"
  echo "Wrote $CONF/config (edit author details there)"
fi

case ":$PATH:" in
  *":$BIN:"*) ;;
  *)
    RC="$HOME/.zshrc"
    LINE='export PATH="$HOME/.local/bin:$PATH"'
    if ! grep -qsF "$LINE" "$RC"; then
      printf '\n# newtex\n%s\n' "$LINE" >> "$RC"
      echo "Added ~/.local/bin to PATH in $RC (open a new terminal)"
    fi
    ;;
esac

command -v latexmk >/dev/null || echo "warning: latexmk not found on PATH; install a TeX distribution" >&2
echo "Installed newtex -> $BIN/newtex (kit: $SHARE)"
