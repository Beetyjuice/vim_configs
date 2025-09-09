" =============================================================================
" VIM CONFIGURATION FILE
" =============================================================================

" -----------------------------------------------------------------------------
" AUTOMATIC VIM-PLUG INSTALLATION
" -----------------------------------------------------------------------------
let data_dir = has('nvim') ? stdpath('data') . '/site' : '~/.vim'
if empty(glob(data_dir . '/autoload/plug.vim'))
  silent execute '!curl -fLo '.data_dir.'/autoload/plug.vim --create-dirs  https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

" -----------------------------------------------------------------------------
" PLUGIN INSTALLATION
" -----------------------------------------------------------------------------
call plug#begin('~/.vim/plugged')

" File Management
Plug 'preservim/nerdtree'                    " File explorer
Plug 'Xuyuanp/nerdtree-git-plugin'          " Git status in NERDTree
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'                     " Fuzzy finder
Plug 'airblade/vim-rooter'                  " Auto change to project root

" LaTeX Support
Plug 'lervag/vimtex'                         " LaTeX support

" Programming & Language Support
Plug 'neoclide/coc.nvim', {'branch': 'release'}  " Autocompletion & LSP
Plug 'sheerun/vim-polyglot'                 " Syntax highlighting for many languages
Plug 'dense-analysis/ale'                   " Linting and fixing
Plug 'tpope/vim-commentary'                 " Easy commenting
Plug 'jiangmiao/auto-pairs'                 " Auto-close brackets/quotes
Plug 'tpope/vim-surround'                   " Surround text with quotes/brackets

" Git Integration
Plug 'tpope/vim-fugitive'                   " Git commands in vim
Plug 'airblade/vim-gitgutter'               " Git diff in gutter

" Display & UI Enhancements
Plug 'vim-airline/vim-airline'              " Status line
Plug 'vim-airline/vim-airline-themes'       " Airline themes
Plug 'morhetz/gruvbox'                      " Color scheme
Plug 'ryanoasis/vim-devicons'               " File icons
Plug 'Yggdroot/indentLine'                  " Show indentation lines
Plug 'lukas-reineke/indent-blankline.nvim'  " Better indent visualization

" Navigation & Movement
Plug 'easymotion/vim-easymotion'            " Fast navigation
Plug 'christoomey/vim-tmux-navigator'       " Tmux integration

" Productivity
Plug 'mbbill/undotree'                      " Undo history visualizer
Plug 'tpope/vim-repeat'                     " Repeat plugin commands
Plug 'terryma/vim-multiple-cursors'         " Multiple cursors

call plug#end()

" -----------------------------------------------------------------------------
" BASIC VIM SETTINGS
" -----------------------------------------------------------------------------
set nocompatible                " Use vim, not vi settings
set number                      " Show line numbers
set relativenumber              " Show relative line numbers
set cursorline                  " Highlight current line
set showcmd                     " Show command in status line
set showmatch                   " Show matching brackets
set ignorecase                  " Case insensitive searching
set smartcase                   " Case sensitive if uppercase present
set incsearch                   " Incremental search
set hlsearch                    " Highlight search results
set wildmenu                    " Enhanced command completion
set wildmode=longest:full,full  " Command completion mode

" Indentation
set autoindent                  " Auto-indent new lines
set smartindent                 " Smart auto-indentation
set expandtab                   " Convert tabs to spaces
set tabstop=4                   " Number of spaces per tab
set shiftwidth=4                " Number of spaces for auto-indent
set softtabstop=4               " Number of spaces per tab when editing

" Display
set wrap                        " Wrap long lines
set linebreak                   " Break lines at word boundaries
set scrolloff=8                 " Keep 8 lines above/below cursor
set sidescrolloff=8             " Keep 8 columns left/right of cursor
set colorcolumn=80              " Show column at 80 characters
set signcolumn=yes              " Always show sign column

" Performance
set updatetime=300              " Faster completion
set timeoutlen=500              " Faster key sequence completion
set lazyredraw                  " Don't redraw during macros

" File handling
set autoread                    " Auto-reload changed files
set backup                      " Enable backups
set backupdir=~/.vim/backup//   " Backup directory
set directory=~/.vim/swap//     " Swap file directory
set undofile                    " Persistent undo
set undodir=~/.vim/undo//       " Undo directory

" Create backup/swap/undo directories if they don't exist
if !isdirectory($HOME."/.vim/backup")
    call mkdir($HOME."/.vim/backup", "p")
endif
if !isdirectory($HOME."/.vim/swap")
    call mkdir($HOME."/.vim/swap", "p")
endif
if !isdirectory($HOME."/.vim/undo")
    call mkdir($HOME."/.vim/undo", "p")
endif

" -----------------------------------------------------------------------------
" APPEARANCE & THEME
" -----------------------------------------------------------------------------
syntax enable                   " Enable syntax highlighting
set termguicolors              " Enable true color support
set background=dark            " Dark background
colorscheme gruvbox            " Set color scheme

" Airline configuration
let g:airline#extensions#tabline#enabled = 1
let g:airline#extensions#tabline#formatter = 'unique_tail'
let g:airline_powerline_fonts = 1
let g:airline_theme = 'gruvbox'

" -----------------------------------------------------------------------------
" PLUGIN CONFIGURATIONS
" -----------------------------------------------------------------------------

" NERDTree Configuration
let NERDTreeShowHidden=1
let NERDTreeQuitOnOpen=0
let NERDTreeAutoDeleteBuffer=1
let NERDTreeMinimalUI=1
let NERDTreeDirArrows=1
let NERDTreeShowLineNumbers=0

" FZF Configuration
let g:fzf_layout = { 'down': '~40%' }
let g:fzf_colors = {
  \ 'fg':      ['fg', 'Normal'],
  \ 'bg':      ['bg', 'Normal'],
  \ 'hl':      ['fg', 'Comment'],
  \ 'fg+':     ['fg', 'CursorLine', 'CursorColumn', 'Normal'],
  \ 'bg+':     ['bg', 'CursorLine', 'CursorColumn'],
  \ 'hl+':     ['fg', 'Statement'],
  \ 'info':    ['fg', 'PreProc'],
  \ 'border':  ['fg', 'Ignore'],
  \ 'prompt':  ['fg', 'Conditional'],
  \ 'pointer': ['fg', 'Exception'],
  \ 'marker':  ['fg', 'Keyword'],
  \ 'spinner': ['fg', 'Label'],
  \ 'header':  ['fg', 'Comment'] }

" VimTeX Configuration with automatic viewer detection
let g:vimtex_quickfix_mode = 0

" Detect system and set appropriate PDF viewer
if has('mac') || has('macunix')
    " macOS
    if executable('skim')
        let g:vimtex_view_method = 'skim'
    else
        let g:vimtex_view_method = 'general'
        let g:vimtex_view_general_viewer = 'open'
        let g:vimtex_view_general_options = '-a Preview'
    endif
elseif has('unix')
    " Linux
    if executable('zathura')
        let g:vimtex_view_method = 'zathura'
    elseif executable('evince')
        let g:vimtex_view_method = 'general'
        let g:vimtex_view_general_viewer = 'evince'
    elseif executable('okular')
        let g:vimtex_view_method = 'general'
        let g:vimtex_view_general_viewer = 'okular'
    elseif executable('xdg-open')
        let g:vimtex_view_method = 'general'
        let g:vimtex_view_general_viewer = 'xdg-open'
    else
        echo "No suitable PDF viewer found. Please install zathura, evince, or okular."
    endif
else
    " Windows or other
    let g:vimtex_view_method = 'general'
    let g:vimtex_view_general_viewer = 'start'
endif

" Check if latexmk is available, otherwise use pdflatex
if executable('latexmk')
    let g:vimtex_compiler_method = 'latexmk'
    let g:vimtex_compiler_latexmk = {
        \ 'build_dir' : '',
        \ 'callback' : 1,
        \ 'continuous' : 1,
        \ 'executable' : 'latexmk',
        \ 'hooks' : [],
        \ 'options' : [
        \   '-verbose',
        \   '-file-line-error',
        \   '-synctex=1',
        \   '-interaction=nonstopmode',
        \   '-pdf',
        \ ],
        \}
elseif executable('pdflatex')
    let g:vimtex_compiler_method = 'generic'
    let g:vimtex_compiler_generic = {
        \ 'command' : 'pdflatex',
        \ 'options' : [
        \   '-file-line-error',
        \   '-interaction=nonstopmode',
        \   '-synctex=1',
        \ ],
        \}
else
    echo "Warning: Neither latexmk nor pdflatex found. LaTeX compilation disabled."
endif

" COC Configuration
let g:coc_global_extensions = [
  \ 'coc-json',
  \ 'coc-tsserver',
  \ 'coc-python',
  \ 'coc-clangd',
  \ 'coc-java',
  \ 'coc-go',
  \ 'coc-rust-analyzer',
  \ 'coc-html',
  \ 'coc-css',
  \ 'coc-yaml',
  \ 'coc-vimtex'
  \ ]

" ALE Configuration
let g:ale_linters = {
\   'python': ['flake8', 'pylint'],
\   'javascript': ['eslint'],
\   'typescript': ['eslint'],
\   'c': ['clang'],
\   'cpp': ['clang++'],
\   'rust': ['cargo'],
\   'go': ['gopls'],
\}

let g:ale_fixers = {
\   '*': ['remove_trailing_lines', 'trim_whitespace'],
\   'python': ['black', 'isort'],
\   'javascript': ['prettier'],
\   'typescript': ['prettier'],
\   'css': ['prettier'],
\   'html': ['prettier'],
\   'json': ['prettier'],
\   'rust': ['rustfmt'],
\   'go': ['gofmt'],
\}

let g:ale_fix_on_save = 1
let g:ale_completion_enabled = 0  " Use COC instead

" IndentLine Configuration
let g:indentLine_char = '│'
let g:indentLine_color_term = 239

" GitGutter Configuration
let g:gitgutter_enabled = 1
let g:gitgutter_map_keys = 0

" -----------------------------------------------------------------------------
" KEY MAPPINGS
" -----------------------------------------------------------------------------

" Set leader key
let mapleader = " "

" File Operations
nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>
nnoremap <leader>x :x<CR>

" NERDTree
nnoremap <C-n> :NERDTreeToggle<CR>
nnoremap <C-f> :NERDTreeFind<CR>

" FZF
nnoremap <leader>f :Files<CR>
nnoremap <leader>b :Buffers<CR>
nnoremap <leader>r :Rg<CR>
nnoremap <leader>l :Lines<CR>

" Window Navigation
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Buffer Navigation
nnoremap <leader>] :bnext<CR>
nnoremap <leader>[ :bprev<CR>
nnoremap <leader>bd :bdelete<CR>

" Search and Replace
nnoremap <leader>s :%s/
nnoremap <ESC><ESC> :nohlsearch<CR>

" Git Commands
nnoremap <leader>gs :Git status<CR>
nnoremap <leader>gc :Git commit<CR>
nnoremap <leader>gp :Git push<CR>
nnoremap <leader>gl :Git log<CR>

" COC Mappings
nmap <silent> gd <Plug>(coc-definition)
nmap <silent> gy <Plug>(coc-type-definition)
nmap <silent> gi <Plug>(coc-implementation)
nmap <silent> gr <Plug>(coc-references)
nnoremap <silent> K :call <SID>show_documentation()<CR>
nmap <leader>rn <Plug>(coc-rename)
inoremap <silent><expr> <TAB>
      \ coc#pum#visible() ? coc#pum#next(1) :
      \ CheckBackspace() ? "\<Tab>" :
      \ coc#refresh()
inoremap <expr><S-TAB> coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"
inoremap <silent><expr> <CR> coc#pum#visible() ? coc#pum#confirm()
                              \: "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"

" LaTeX specific mappings
autocmd FileType tex nmap <buffer> <F5> <plug>(vimtex-compile)
autocmd FileType tex nmap <buffer> <F6> <plug>(vimtex-view)

" UndoTree
nnoremap <leader>u :UndotreeToggle<CR>

" ALE
nmap <silent> <leader>aj :ALENext<cr>
nmap <silent> <leader>ak :ALEPrevious<cr>

" -----------------------------------------------------------------------------
" AUTOCOMMANDS
" -----------------------------------------------------------------------------

" Auto-compile LaTeX on save
autocmd BufWritePost *.tex VimtexCompile

" Return to last edit position when opening files
autocmd BufReadPost *
     \ if line("'\"") > 0 && line("'\"") <= line("$") |
     \   exe "normal! g`\"" |
     \ endif

" Remove trailing whitespace on save
autocmd BufWritePre * %s/\s\+$//e

" Set filetype specific settings
autocmd FileType python setlocal tabstop=4 shiftwidth=4 softtabstop=4
autocmd FileType javascript setlocal tabstop=2 shiftwidth=2 softtabstop=2
autocmd FileType html setlocal tabstop=2 shiftwidth=2 softtabstop=2
autocmd FileType css setlocal tabstop=2 shiftwidth=2 softtabstop=2

" -----------------------------------------------------------------------------
" HELPER FUNCTIONS
" -----------------------------------------------------------------------------

function! CheckBackspace() abort
  let col = col('.') - 1
  return !col || getline('.')[col - 1]  =~# '\s'
endfunction

function! s:show_documentation()
  if (index(['vim','help'], &filetype) >= 0)
    execute 'h '.expand('<cword>')
  elseif (coc#rpc#ready())
    call CocActionAsync('doHover')
  else
    execute '!' . &keywordprg . " " . expand('<cword>')
  endif
endfunction

" -----------------------------------------------------------------------------
" FINAL SETUP
" -----------------------------------------------------------------------------

" Enable filetype plugins
filetype plugin indent on

" Source local vimrc if it exists
if filereadable(expand("~/.vimrc.local"))
  source ~/.vimrc.local
endif
