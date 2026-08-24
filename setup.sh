#!/usr/bin/env bash
# Link this repository's vimrc into $HOME, keeping a backup of any existing file.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE="$REPO_DIR/.vimrc"
TARGET="${HOME}/.vimrc"
UNDO_DIR="${HOME}/.vim/undo"

log() {
  printf '[setup] %s\n' "$*"
}

die() {
  printf '[setup] error: %s\n' "$*" >&2
  exit 1
}

[[ -f "$SOURCE" ]] || die "missing $SOURCE"

mkdir -p "$UNDO_DIR"
log "undo directory ready at $UNDO_DIR"

if [[ -L "$TARGET" ]]; then
  current="$(readlink "$TARGET")"
  if [[ "$current" == "$SOURCE" ]]; then
    log "$TARGET already points here"
    exit 0
  fi
  log "removing stale link to $current"
  rm -f "$TARGET"
elif [[ -e "$TARGET" ]]; then
  stamp="$(date +%Y%m%d%H%M%S)"
  backup="$TARGET.bak.$stamp"
  mv "$TARGET" "$backup"
  log "existing file moved to $backup"
fi

ln -s "$SOURCE" "$TARGET"
log "linked $TARGET -> $SOURCE"

if command -v vim >/dev/null 2>&1; then
  log "vim found: $(vim --version | head -n 1)"
else
  log "vim is not on PATH; install it before opening the config"
fi

log "done"
