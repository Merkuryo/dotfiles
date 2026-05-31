# Main zsh configuration
# Sources modular config files

# History
HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.zsh_history
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt SHARE_HISTORY

# Completion
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# Prompt (minimal, fast — no external dependencies)
autoload -Uz vcs_info
precmd() { vcs_info }
zstyle ':vcs_info:git:*' formats ' (%b)'
setopt PROMPT_SUBST
PROMPT='%F{cyan}%~%f%F{yellow}${vcs_info_msg_0_}%f %F{green}❯%f '

# Options
setopt AUTO_CD
setopt CORRECT
setopt GLOB_DOTS

# Source modules
[ -f ~/.aliases.zsh ] && source ~/.aliases.zsh
[ -f ~/.local.zsh   ] && source ~/.local.zsh

# PATH additions
export PATH="$HOME/.local/bin:$HOME/bin:$PATH"

# Editor
export EDITOR="nvim"
export VISUAL="nvim"

# Less / pager
export LESS="-R --quit-if-one-screen"

# fzf (if installed)
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
