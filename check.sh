#!/usr/bin/env bash
# Static checks for the minimal vimrc shipped in this repository.
set -euo pipefail

TARGET="${1:-.vimrc}"

REQUIRED=(
  "set nocompatible"
  "set number"
  "set autoindent"
  "set expandtab"
  "set shiftwidth=4"
  "set tabstop=4"
  "filetype plugin indent on"
)

failures=0

usage() {
  printf 'usage: %s [vimrc-path]\n' "${0##*/}"
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
  usage
  exit 0
fi

if [[ ! -f "$TARGET" ]]; then
  printf 'error: %s not found\n' "$TARGET" >&2
  exit 2
fi

has_setting() {
  grep -Fqx -- "$1" "$TARGET"
}

report() {
  printf '%-4s %s\n' "$1" "$2"
}

for setting in "${REQUIRED[@]}"; do
  if has_setting "$setting"; then
    report ok "$setting"
  else
    report miss "$setting"
    failures=$((failures + 1))
  fi
done

if grep -Eq '^[[:space:]]*set[[:space:]]+tabstop=8' "$TARGET"; then
  printf 'note: tabstop=8 found, check that this file type wants it\n'
fi

if [[ "$failures" -gt 0 ]]; then
  printf '%d required setting(s) missing\n' "$failures" >&2
  exit 1
fi

printf 'all %d required settings present\n' "${#REQUIRED[@]}"
