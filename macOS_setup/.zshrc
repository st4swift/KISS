# ============================================================================
# Environment & PATH (deduplicated; ~/.local/bin and Homebrew LLVM first)
# ============================================================================
typeset -U path PATH

if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

path=(
  "$HOME/.local/bin"
  "/opt/homebrew/opt/llvm/bin"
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
if [[ -r /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
  source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
  ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'               # Muted gray suggestion text
  ZSH_AUTOSUGGEST_STRATEGY=(history completion)
  bindkey '^E' autosuggest-accept                      # Ctrl+E or Right Arrow to accept
fi

# Must remain at the very end of .zshrc
if [[ -r /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
  source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi
