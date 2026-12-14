#!/usr/bin/env bash
set -euo pipefail

# ============================================================================
# macOS 新机一键初始化脚本
# 安装 Homebrew、LLVM/Clang(C23)、Vim、Zed、Mole、yt-dlp、FFmpeg、IINA、VLC 等
# 并自动部署 ~/.zshrc（含语法高亮与历史联想）与 ~/.vimrc（含 C23 & JSON 缩进配置）
# ============================================================================

log()  { printf "\n\033[1;36m==> %s\033[0m\n" "$*"; }
ok()   { printf "\033[1;32m  ✓ %s\033[0m\n" "$*"; }
warn() { printf "\033[1;33m  ! %s\033[0m\n" "$*"; }

# ----------------------------------------------------------------------------
# 1. 检查 Xcode Command Line Tools
# ----------------------------------------------------------------------------
log "检查 Xcode Command Line Tools"
if ! xcode-select -p &>/dev/null; then
  warn "未检测到 Xcode Command Line Tools，正在触发安装弹窗..."
  xcode-select --install || true
  warn "请在弹窗中完成安装后，重新运行本脚本。"
  exit 1
else
  ok "Xcode Command Line Tools 已就绪"
fi

# ----------------------------------------------------------------------------
# 2. 安装并初始化 Homebrew
# ----------------------------------------------------------------------------
log "检查并安装 Homebrew"
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
else
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  elif [[ -x /usr/local/bin/brew ]]; then
    eval "$(/usr/local/bin/brew shellenv)"
  fi
fi

BREW_PREFIX="$(brew --prefix)"
ok "Homebrew 已就绪: ${BREW_PREFIX}"

log "更新 Homebrew 索引"
brew update

# ----------------------------------------------------------------------------
# 3. 安装 CLI 工具与 C23 工具链（llvm 已包含最新 clang / clangd / clang-format）
# ----------------------------------------------------------------------------
FORMULAE=(
  llvm
  vim
  cmake
  ninja
  git
  mole
  yt-dlp
  ffmpeg
  htop
  wget
  zsh-autosuggestions
  zsh-syntax-highlighting
)

log "安装 Homebrew Formulae"
for pkg in "${FORMULAE[@]}"; do
  if brew list --formula "$pkg" &>/dev/null; then
    ok "${pkg} 已安装，跳过"
  else
    brew install "$pkg"
    ok "${pkg} 安装完成"
  fi
done

# ----------------------------------------------------------------------------
# 4. 安装 GUI 应用（Casks）
# ----------------------------------------------------------------------------
CASKS=(
  zed
  iina
  vlc
)

log "安装 Homebrew Casks"
for app in "${CASKS[@]}"; do
  if brew list --cask "$app" &>/dev/null; then
    ok "${app} 已安装，跳过"
  else
    brew install --cask "$app"
    ok "${app} 安装完成"
  fi
done

# ----------------------------------------------------------------------------
# 5. 备份并写入 ~/.zshrc 与 ~/.vimrc
# ----------------------------------------------------------------------------
mkdir -p "$HOME/.local/bin"
BACKUP_TS="$(date +%Y%m%d_%H%M%S)"

backup_if_exists() {
  local target="$1"
  if [[ -f "$target" ]]; then
    cp "$target" "${target}.bak.${BACKUP_TS}"
    warn "已备份原有 ${target} -> ${target}.bak.${BACKUP_TS}"
  fi
}

log "部署 ~/.zshrc"
backup_if_exists "$HOME/.zshrc"
cat <<'EOF' > "$HOME/.zshrc"
# ============================================================================
# Environment & PATH (deduplicated; ~/.local/bin and Homebrew LLVM first)
# ============================================================================
typeset -U path PATH

if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

BREW_PREFIX="${HOMEBREW_PREFIX:-/opt/homebrew}"

path=(
  "$HOME/.local/bin"
  "${BREW_PREFIX}/opt/llvm/bin"
  $path
)
export PATH

export EDITOR=vim
export VISUAL=vim

# ============================================================================
# Colors (Prompt / ls / grep / completion menu)
# ============================================================================
PROMPT='%F{green}%n%f %F{cyan}%~%f %F{yellow}%#%f '

export CLICOLOR=1
export LSCOLORS=GxFxCxDxBxegedabagaced

alias ls='ls -G'
alias ll='ls -lhF'
alias la='ls -ahlF'
alias l='ls -CFlHA'
alias grep='grep --color=auto'

# Optional: C code formatting
# alias cf='clang-format --style=google -i'

# ============================================================================
# Vi Mode
# ============================================================================
bindkey -v
export KEYTIMEOUT=1                                    # Fast Esc transition
bindkey '^R' history-incremental-search-backward       # Keep Ctrl+R history search
bindkey '^?' backward-delete-char                      # Fix Backspace in Insert mode

# ============================================================================
# History & Completion
# ============================================================================
HISTFILE="$HOME/.zsh_history"
HISTSIZE=5000
SAVEHIST=5000
setopt HIST_IGNORE_DUPS HIST_IGNORE_SPACE SHARE_HISTORY

autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' list-colors 'di=36;1:ln=35:so=32:pi=33:ex=31:bd=34;46:cd=34;43'

# ============================================================================
# Zsh Plugins (autosuggestions BEFORE syntax-highlighting)
# ============================================================================
if [[ -r "${BREW_PREFIX}/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]]; then
  source "${BREW_PREFIX}/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
  ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'               # Muted gray suggestion text
  ZSH_AUTOSUGGEST_STRATEGY=(history completion)
  bindkey '^E' autosuggest-accept                      # Ctrl+E or Right Arrow to accept
fi

# Must remain at the very end of .zshrc
if [[ -r "${BREW_PREFIX}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]]; then
  source "${BREW_PREFIX}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
fi
EOF
ok "~/.zshrc 写入完成"

log "部署 ~/.vimrc"
backup_if_exists "$HOME/.vimrc"
cat <<'EOF' > "$HOME/.vimrc"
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
        \ : (executable('/usr/local/opt/llvm/bin/clang')
        \   ? '/usr/local/opt/llvm/bin/clang'
        \   : 'clang')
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
EOF
ok "~/.vimrc 写入完成"

# ----------------------------------------------------------------------------
# 6. 验证安装结果
# ----------------------------------------------------------------------------
log "验证核心工具版本"
printf "  clang : %s\n" "$("${BREW_PREFIX}/opt/llvm/bin/clang" --version | head -n 1)"
printf "  vim   : %s\n" "$("${BREW_PREFIX}/bin/vim" --version | head -n 1)"
printf "  cmake : %s\n" "$(cmake --version | head -n 1)"
printf "  yt-dlp: %s\n" "$(yt-dlp --version)"
printf "  ffmpeg: %s\n" "$(ffmpeg -version | head -n 1)"
printf "  mole  : %s\n" "$(mole --version 2>/dev/null || echo 'installed (run mo)')"

log "全部完成！请执行以下命令立即加载新配置："
printf "  exec zsh\n"
