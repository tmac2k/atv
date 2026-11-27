#!/bin/sh
# Uninstall atv: remove the ~/.local/bin symlink and the pyatv venv.
# Pass --purge to also delete pairing credentials and atv config.
set -e
here=$(cd "$(dirname "$0")" && pwd)
venv="$HOME/.local/share/pyatv-venv"
link="$HOME/.local/bin/atv"

purge=0
case "$1" in
    --purge) purge=1 ;;
    "") ;;
    *) echo "usage: $0 [--purge]" >&2; exit 2 ;;
esac

if [ -L "$link" ]; then
    if [ "$(readlink "$link")" = "$here/atv" ]; then
        rm "$link"
        echo "Removed $link"
    else
        echo "Leaving $link (points to $(readlink "$link"), not this checkout)"
    fi
elif [ -e "$link" ]; then
    echo "Leaving $link (not a symlink created by install.sh)"
fi

if [ -d "$venv" ]; then
    rm -rf "$venv"
    echo "Removed $venv"
fi

if [ "$purge" = 1 ]; then
    for p in "$HOME/.config/atv" "$HOME/.pyatv.conf"; do
        if [ -e "$p" ]; then
            rm -rf "$p"
            echo "Removed $p"
        fi
    done
else
    echo "Kept ~/.pyatv.conf (pairing credentials) and ~/.config/atv; use --purge to remove them"
fi
