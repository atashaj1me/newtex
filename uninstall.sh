#!/usr/bin/env bash
# Remove the installed CLI and kit. Leaves ~/.config/newtex and your
# projects untouched (projects are self-contained).
set -euo pipefail
rm -f "$HOME/.local/bin/newtex"
rm -rf "$HOME/.local/share/newtex"
echo "Removed newtex. Config kept at ~/.config/newtex/config; PATH line in ~/.zshrc left as is."
