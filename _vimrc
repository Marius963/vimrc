"source $VIMRUNTIME/vimrc_example.vim
"source $VIMRUNTIME/mswin.vim
"behave mswin
scriptencoding utf-8
set encoding=utf-8
"runtime mswin.vim
syntax on

" Uncomment the following to have Vim jump to the last position when
" reopening a file
if has("autocmd")
    au BufReadPost * if line("'\"") > 1 && line("'\"") <= line("$") | exe "normal! g'\"" | endif
endif
" Flag extra whitespaces in python files
au BufRead, BufNewFile *.py,*.pyw,*.c,*.h match BadWhitespace /\s\+$/

filetype plugin on
filetype indent on

set backupdir=~\vimfiles\backupdir
set undodir=~\vimfiles\undodir

command! -nargs=* PyRun !python % <args>
"-------------------------------------------------------------------------------
" Various settings
"-------------------------------------------------------------------------------
set nocompatible
set autoindent                  " copy indent from current line
set tabstop=4                   " number of spaces that a <Tab> counts for
set softtabstop=4               " changes tab to four spaces
set shiftwidth=4                " number of spaces to use for each step of indent
set expandtab        	        " expand tabs into spaces
set autoread                    " read open files again when changed outside Vim
set autowrite                   " write a modified buffer on each :next , ...
set backspace=indent,eol,start  " backspacing over everything in insert mode
set backup                      " keep a backup file
set browsedir=current           " which directory to use for the file browser
set complete+=k                 " scan the files given with the 'dictionary'option
set history=50                  " keep 50 lines of command line history
set hlsearch                    " highlightthe last used search pattern
set incsearch                   " do incremental searching
set listchars=tab:>.,eol:\$     " strings to use in 'list' mode
set mouse=a                     " enable the use of the mouse
"set mouse=                     " disable the use of the mouse
set popt=left:8pc,right:3pc     " print options
set ruler                       " show the cursor position all the time
set showmatch                   " show matching brackets
set showcmd                     " display incomplete commands
set smartindent                 " smart autoindenting when starting a new line
set visualbell                  " visual bell instead of beeping
set wildignore=*.bak,*.o,*.e,*~ " wildmenu: ignore these extensions
set wildmenu                    " command-line completion in an enhanced mode
set ignorecase		            " Do case insensitive matching
set smartcase		            " Do smart case matching
set hidden                      " Hide buffers when they are abandoned
set lazyredraw                    " don't redraw during macrhow
set tw=0						" Disabled autowrap
set wm=0                        " Disabled autowrap
set nowrap                      " do not wrap lines
set cm=blowfish
set encoding=utf-8				"Encoding
set background=dark
"
"-------------------------------------------------------------------------------
"  highlight paired brackets
"-------------------------------------------------------------------------------
highlight MatchParen ctermbg=blue guibg=lightyellow
"-------------------------------------------------------------------------------
nnoremap <silent><S-F1> :call Help()<CR>
func Help()
    let x= ['F2 - write file without confirmation',
                \'F4 - Lex, F5 - run python, F6 - Alefix',
                \'F10 - set number, S-F10 - Set no number',
                \'F12 - toggle paste',
                \'Tab - next buffer, S-Tab - previous buffer',
                \'C-x - delete current buffer',
                \'C-x C-l - in insert mode whole line completion',
                \'C-n C-p - in insert word completion',
                \'C-I, C-O - follow edits',
                \'Leader c - edit vimrc ,Leader r - source vimrc',
                \'Leader v - Vifm, gi- last insert' ]
    :call popup_notification(x, #{time:9000, close:'click'})
    return
endfunc
nnoremap <silent><Enter> :call popup_clear(1)<CR>
nnoremap <silent> <F2>      :write<CR>
nnoremap <silent> <F4>      :Lex<CR>
nnoremap <silent> <F5>      :w<CR>:!python %<CR>
nnoremap <silent> <F6>      :ALEFix<CR>
nnoremap <silent> <F10>     :set number<CR>
nnoremap <silent> <S-F10>   :set nonumber<CR>
set pastetoggle             =<F12>
nnoremap <C-x>              :bd<CR>
nnoremap <S-Left>           :q<CR>
let mapleader = ","
nnoremap <Leader>c                 :e $MYVIMRC<CR>
nnoremap <Leader>r                 :so $MYVIMRC<CR>
nnoremap <Leader>v         :Vifm<CR>
"nnoremap <Leader>cc         *<C-O>:%s///gn<CR>
"-------------------------------------------------------------------------------
" comma always followed by a space
"-------------------------------------------------------------------------------
inoremap  ,  ,<Space>
"
"-------------------------------------------------------------------------------
" autocomplete parenthesis, (brackets) and braces
"-------------------------------------------------------------------------------
" inoremap  (  ()<Left>
" inoremap  [  []<Left>
" inoremap  {  {}<Left>
"
" vnoremap  (  s()<Esc>P<Right>%
" vnoremap  [  s[]<Esc>P<Right>%
" vnoremap  {  s{}<Esc>P<Right>%
"
" surround content with additional spaces
"
" vnoremap  )  s(  )<Esc><Left>P<Right><Right>%
" vnoremap  ]  s[  ]<Esc><Left>P<Right><Right>%
" vnoremap  }  s{  }<Esc><Left>P<Right><Right>%
"
"-------------------------------------------------------------------------------
" autocomplete quotes (visual and select mode)
"-------------------------------------------------------------------------------
" xnoremap  '  s''<Esc>P<Right>
" xnoremap  "  s""<Esc>P<Right>
" xnoremap  `  s``<Esc>P<Right>
"
"-------------------------------------------------------------------------------
" The current directory is the directory of the file in the current window.
"-------------------------------------------------------------------------------
if has("autocmd")
    autocmd BufEnter * :lchdir %:p:h
endif
"
"-------------------------------------------------------------------------------
" Fast switching between buffers
" The current buffer will be saved before switching to the next one.
" Choose :bprevious or :bnext
"-------------------------------------------------------------------------------
nnoremap  <silent> <tab>       :if &modifiable && !&readonly &&
            \                      &modified <CR> :write<CR> :endif<CR>:bnext<CR>
nnoremap  <silent> <s-tab>       :if &modifiable && !&readonly &&
            \                      &modified <CR> :write<CR> :endif<CR>:bprevious<CR>
"
"===================================================================================
" VARIOUS PLUGIN CONFIGURATIONS
"===================================================================================
call plug#begin('c:\users\mc\vimfiles\plugged')
"Plug 'WolfgangMehner/perl-support'
Plug 'joshdick/onedark.vim'
Plug 'jnurmine/Zenburn'
Plug 'iCyMind/NeoSOlarized'
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
Plug 'tpope/vim-surround'
Plug 'tpope/vim-commentary'
Plug 'vifm/vifm.vim'
Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim'
Plug 'vim-python/python-syntax'
Plug 'dense-analysis/ale'
"Plug 'davidhalter/jedi-vim'             "autocompletion
"Plug 'hashivim/vim-terraform'
call plug#end()
let g:airline#extensions#tabline#enabled = 1
let g:airline#extensions#tabline#buffer_nr_show = 1
let g:airline_powerline_fonts = 1
let g:ale_linters = { 'python': ['flake8', 'pylint']}
" let g:ale_linters = { 'terraform': ['tflint']}
let g:ale_fixers = {
            \'*': ['remove_trailing_lines', 'trim_whitespace'],
            \'terraform': ['terraform'],
            \'python': ['isort','autopep8','autoflake']}
let g:python_highlight_all = 1
let g:ale_python_pylint_options = '--disable=C0103, W0105'
let g:ale_fix_on_save = 1
let g:netrw_banner = 0
let g:netrw_altv = 1           "splits always to the left
let g:netrw_winsize = 25
let g:netrw_browse_split = 4   "open files in left window
let g:netrw_keepdir = 0     "syncs the browsing directory with current buffer
set termguicolors
set t_Co=256
colorscheme NeoSolarized
packloadall
silent! helptags ALL
