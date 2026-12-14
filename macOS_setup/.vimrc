" ============================================================================
" General
" ============================================================================
set nocompatible
set encoding=utf-8
set fileencodings=utf-8,gbk,latin1
set backspace=indent,eol,start
set mouse=a
set clipboard=unnamed          " Sync with macOS system clipboard
set hidden                     " Allow switching buffers without saving
set updatetime=300
set signcolumn=yes

let mapleader = " "

" ============================================================================
" Line Numbers & UI
" ============================================================================
set number                     " Absolute line number on current line
set relativenumber             " Relative line numbers on other lines
set cursorline                 " Highlight current line
set showcmd                    " Show incomplete commands in bottom bar
set wildmenu                   " Enhanced command-line completion
set scrolloff=5                " Keep 5 lines visible above/below cursor

" ============================================================================
" Syntax Highlighting & Colors
" ============================================================================
let g:c_syntax_for_h = 1       " Treat .h files as C instead of C++
syntax on
filetype plugin indent on
set background=dark

" Enable truecolor outside default macOS Terminal.app
if has('termguicolors') && $TERM_PROGRAM !=# 'Apple_Terminal'
  set termguicolors
endif
silent! colorscheme habamax    " Built-in Vim 9 dark colorscheme

" ============================================================================
" Indentation: 4 spaces on Enter auto-indent, 2 spaces on manual Tab
" ============================================================================
set expandtab                  " Always use spaces instead of literal Tabs
set shiftwidth=4               " Auto-indent on Enter (cindent/smartindent) and >> / << = 4 spaces
set tabstop=2                  " Display width of existing Tabs = 2 spaces
set softtabstop=2              " Manual Tab / Backspace step = 2 spaces
set nosmarttab                 " Keep leading-line Tab at softtabstop (2 spaces)
set autoindent
set smartindent

" Insert mode: Enter between {} or [] expands into a 4-space indented block
function! s:SmartEnter() abort
  let l:prev = getline('.')[col('.') - 2]
  let l:next = getline('.')[col('.') - 1]
  if (l:prev ==# '{' && l:next ==# '}') || (l:prev ==# '[' && l:next ==# ']')
    return "\<CR>\<Esc>O"
  endif
  return "\<CR>"
endfunction
inoremap <expr> <CR> <SID>SmartEnter()

" ============================================================================
" Search
" ============================================================================
set incsearch                  " Incremental search
set hlsearch                   " Highlight search matches
set ignorecase                 " Case-insensitive search by default
set smartcase                  " Case-sensitive when uppercase letters are used
nnoremap <silent> <leader>h :nohlsearch<CR>

" ============================================================================
" C23 Development Environment & Makefile Protection
" ============================================================================
function! s:SetupC23() abort
  setlocal cindent
  setlocal cinoptions=:0,l1,g0,t0,(0
  setlocal colorcolumn=80

  let l:cc = executable('/opt/homebrew/opt/llvm/bin/clang')
        \ ? '/opt/homebrew/opt/llvm/bin/clang'
        \ : 'clang'
  let &l:makeprg = l:cc
        \ . ' -std=c23 -Wall -Wextra -Wpedantic -g'
        \ . ' -fsanitize=address,undefined "%" -o "%:r"'

  " Build and check errors/warnings in Quickfix
  nnoremap <buffer> <silent> <F6> :call <SID>BuildC23()<CR>
  nnoremap <buffer> <silent> <leader>b :call <SID>BuildC23()<CR>

  " Save, build, and run
  nnoremap <buffer> <silent> <F5> :call <SID>RunC23()<CR>
  nnoremap <buffer> <silent> <leader>r :call <SID>RunC23()<CR>
endfunction

function! s:BuildC23() abort
  update
  silent make!
  redraw!
  cwindow
endfunction

function! s:RunC23() abort
  update
  silent make!
  redraw!
  if v:shell_error != 0
    cwindow
  else
    cclose
    execute '!' . shellescape('./' . expand('%:r'))
  endif
endfunction

augroup c23_env
  autocmd!
  autocmd FileType c call s:SetupC23()

  " Supplement C23 keyword syntax highlighting
  autocmd Syntax c syntax keyword cType bool typeof typeof_unqual _BitInt _Decimal32 _Decimal64 _Decimal128
  autocmd Syntax c syntax keyword cConstant nullptr true false
  autocmd Syntax c syntax keyword cStorageClass constexpr alignas thread_local
  autocmd Syntax c syntax keyword cOperator alignof
  autocmd Syntax c syntax keyword cStatement static_assert

  " JSON / JSONC: enforce 4-space Enter indent and show quotes normally
  autocmd FileType json,jsonc setlocal expandtab shiftwidth=4 tabstop=2 softtabstop=2 conceallevel=0

  " Keep literal Tabs in Makefiles
  autocmd FileType make setlocal noexpandtab tabstop=4 shiftwidth=4 softtabstop=0
augroup END
