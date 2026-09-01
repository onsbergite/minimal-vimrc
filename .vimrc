" Minimal vimrc: line numbers, sane indentation, no plugins.
" Loaded automatically from ~/.vimrc by Vim 8 and Neovim.

set nocompatible
set encoding=utf-8

" Interface
set number
set relativenumber
set ruler
set showcmd
set showmode
set laststatus=2
set wildmenu
set scrolloff=4
set cursorline

" Search
set incsearch
set hlsearch
set ignorecase
set smartcase

" Indentation
set autoindent
set smartindent
set expandtab
set tabstop=4
set shiftwidth=4
set softtabstop=4
set shiftround
set backspace=indent,eol,start

" Files and history
set hidden
set nobackup
set nowritebackup
set noswapfile
set undofile
set undodir=~/.vim/undo//
set history=200

" Wrapping
set wrap
set linebreak
set breakindent
set textwidth=0

" Splits
set splitright
set splitbelow

" Whitespace markers
set list
set listchars=tab:>-,trail:~,extends:>,precedes:<

" Key maps
let mapleader = ","
nnoremap <leader>w :write<CR>
nnoremap <leader>q :quit<CR>
nnoremap <leader>n :set number! relativenumber!<CR>
nnoremap <leader>s :set list!<CR>
nnoremap <silent> <leader>h :nohlsearch<CR>

" Filetype behaviour
filetype plugin indent on
syntax enable

augroup minimal_indent
  autocmd!
  autocmd FileType make setlocal noexpandtab tabstop=8 shiftwidth=8
  autocmd FileType yaml,json setlocal expandtab tabstop=2 shiftwidth=2 softtabstop=2
  autocmd FileType sh,bash setlocal expandtab tabstop=2 shiftwidth=2 softtabstop=2
  autocmd FileType python setlocal expandtab tabstop=4 shiftwidth=4 softtabstop=4
augroup END

" Trim trailing whitespace on save for code files
function! s:TrimTrailing() abort
  let l:view = winsaveview()
  keeppatterns %s/\s\+$//e
  call winrestview(l:view)
endfunction

augroup trim_whitespace
  autocmd!
  autocmd BufWritePre *.sh,*.py,*.vim,*.json call s:TrimTrailing()
augroup END
