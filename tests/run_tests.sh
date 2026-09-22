#!/usr/bin/env bash
# Exercise check.sh against a good vimrc and several broken ones.
set -uo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CHECK="$ROOT/check.sh"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

pass=0
fail=0

assert_exit() {
  local expected="$1" name="$2" file="$3"
  local actual=0
  bash "$CHECK" "$file" >"$TMP/last.log" 2>&1 || actual=$?
  if [[ "$actual" -eq "$expected" ]]; then
    printf 'ok   %s\n' "$name"
    pass=$((pass + 1))
  else
    printf 'FAIL %s (expected exit %d, got %d)\n' "$name" "$expected" "$actual"
    sed 's/^/     /' "$TMP/last.log"
    fail=$((fail + 1))
  fi
}

write_complete() {
  cat >"$1" <<'VIM'
set nocompatible
set number
set autoindent
set expandtab
set shiftwidth=4
set tabstop=4
filetype plugin indent on
VIM
}

write_complete "$TMP/complete.vimrc"
assert_exit 0 "complete vimrc passes" "$TMP/complete.vimrc"

grep -v 'set expandtab' "$TMP/complete.vimrc" >"$TMP/no-expandtab.vimrc"
assert_exit 1 "missing expandtab is reported" "$TMP/no-expandtab.vimrc"

grep -v 'set shiftwidth=4' "$TMP/complete.vimrc" >"$TMP/no-shiftwidth.vimrc"
assert_exit 1 "missing shiftwidth is reported" "$TMP/no-shiftwidth.vimrc"

assert_exit 2 "missing file exits two" "$TMP/does-not-exist.vimrc"
assert_exit 0 "help flag exits zero" "--help"

printf '\n%d passed, %d failed\n' "$pass" "$fail"
[[ "$fail" -eq 0 ]]
