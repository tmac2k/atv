#!/bin/sh
# Install atv into ~/.local/bin (symlinked to this checkout).
set -e
here=$(cd "$(dirname "$0")" && pwd)
venv="$HOME/.local/share/pyatv-venv"
if [ ! -x "$venv/bin/python" ]; then
    python3 -m venv "$venv"
fi
"$venv/bin/pip" install -q -r "$here/requirements.txt"
mkdir -p "$HOME/.local/bin"
chmod +x "$here/atv"
ln -sf "$here/atv" "$HOME/.local/bin/atv"
echo "Installed atv to ~/.local/bin/atv"
