#!/usr/bin/env bash
# install.sh — link tmux.conf into place. Run from the repo root, INSIDE the
# environment where tmux runs (WSL, MSYS2, Git-Bash, Linux, macOS):
#   ./install.sh
set -euo pipefail
repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
src="$repo/tmux.conf"
dst="$HOME/.tmux.conf"

# Back up an existing real file (not our symlink).
if [ -e "$dst" ] && [ ! -L "$dst" ]; then
  cp "$dst" "$dst.bak"
  echo "Backed up existing config to $dst.bak"
fi

ln -sfn "$src" "$dst"
echo "Symlinked $dst -> $src"

# Reload if a tmux server is running.
if tmux info >/dev/null 2>&1; then
  tmux source-file "$dst" && echo "Reloaded into running tmux server."
else
  echo "Saved. Applies on next tmux launch."
fi
