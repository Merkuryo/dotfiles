" Minimal neovim config for editing configs and code
" No plugins required — works out of the box

" ── General ───────────────────────────────────────────────
set nocompatible
set encoding=utf-8
set history=1000
set autoread
set hidden

" ── UI ────────────────────────────────────────────────────
set number
set relativenumber
set cursorline
set signcolumn=yes
set scrolloff=8
set sidescrolloff=8
set showmatch
set wildmenu
set wildmode=list:longest,full
set laststatus=2
set ruler

" ── Search ────────────────────────────────────────────────
set incsearch
set hlsearch
set ignorecase
set smartcase
nnoremap <Esc> :nohlsearch<CR>

" ── Indentation ───────────────────────────────────────────
set expandtab
set tabstop=2
set softtabstop=2
set shiftwidth=2
set autoindent
set smartindent

" ── Files ─────────────────────────────────────────────────
set noswapfile
set nobackup
set undofile
set undodir=~/.vim/undodir

" ── Keybindings ───────────────────────────────────────────
let mapleader = " "
nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>
nnoremap <leader>e :Explore<CR>
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l
nnoremap <leader>y "+y
vnoremap <leader>y "+y

" ── Colors ────────────────────────────────────────────────
syntax on
set background=dark
colorscheme desert
