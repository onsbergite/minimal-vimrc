# minimal-vimrc

A small vimrc that turns on line numbers and indentation rules and stays
out of the way otherwise. It was written while learning Vim configuration,
so every setting is commented in the file and can be removed again.

## What it sets

- `number` and `relativenumber` for a visible cursor position
- `autoindent`, `smartindent`, and `expandtab` with four spaces
- per-filetype overrides for `make`, `yaml`, `json`, `sh`, and `python`
- search that ignores case unless the pattern has capitals
- trailing whitespace trimmed on save for code files

## Install

```sh
git clone https://github.com/onsbergite/minimal-vimrc
cd minimal-vimrc
./setup.sh
```

`setup.sh` moves an existing `~/.vimrc` to `~/.vimrc.bak.<timestamp>` and
then links the repository copy into place. The undo directory
`~/.vim/undo` is created if it does not exist.

## Checks

```sh
./check.sh .vimrc
```

The script prints one line per required setting and exits non-zero when
something is missing. The test suite wraps it:

```sh
./tests/run_tests.sh
```

## Caveats

- Neovim reads the same file, but nothing here is Neovim-specific.
- No plugin manager is involved, so there is nothing to update.
- `relativenumber` needs Vim 7.4 or newer.
