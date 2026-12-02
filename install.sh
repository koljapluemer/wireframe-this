#!/usr/bin/env bash
# Symlink this repo as the `wireframe-this` skill for Claude Code and Codex CLI.
set -euo pipefail
SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
NAME=wireframe-this
chmod +x "$SRC/bin/wf"

link() {
  local dir="$1"
  mkdir -p "$dir"
  if [ -e "$dir/$NAME" ] && [ ! -L "$dir/$NAME" ]; then
    echo "skip: $dir/$NAME exists and is not a symlink"; return
  fi
  ln -sfn "$SRC" "$dir/$NAME"
  echo "linked $dir/$NAME -> $SRC"
}

link "${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills"
link "${CODEX_HOME:-$HOME/.codex}/skills"
[ -d "$HOME/.agents" ] && link "$HOME/.agents/skills"

command -v node >/dev/null || echo "warning: node not found on PATH (needed for bin/wf)"
echo "done. Optional: put $SRC/bin on PATH to use 'wf' directly."
