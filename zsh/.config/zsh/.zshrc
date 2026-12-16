bindkey -e

HISTSIZE=50000
SAVEHIST=50000

# Save commands immediately as they are typed
setopt INC_APPEND_HISTORY

# to see each other's commands in real time
setopt SHARE_HISTORY

alias ls="ls -G"
alias cat="bat"
alias vim="nvim"
alias cd="z"
alias lg="lazygit"

eval "$(starship init zsh)"
eval "$(zoxide init zsh)"
eval "$(fzf --zsh)"

autoload -Uz abbr

abbr tf="terraform"
abbr dstop='docker stop $(docker ps -aq)'

abbr gco="git switch"
abbr gst="git status"
abbr gfa="git fetch --all --prune --jobs=10"
abbr gcm="git switch main"
abbr gsm="git switch main"

if ((${+aliases[run-help]})); then unalias run-help; fi
autoload -Uz run-help
alias help='run-help'

autoload -Uz compinit
# Regenerate .zcompdump only once every 24 hours (-C skips security/fpath checks)
if [[ -n ${ZDOTDIR:-$HOME}/.zcompdump(#qN.mh+24) ]]; then
  compinit
else
  compinit -C
fi

# 1. Case-insensitive matching (cd doc -> Documents)
# 2. Partial word completion after separators (cd my_f -> my_folder)
# 3. Substring matching anywhere in the name (cd cume -> Documents)
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*' menu select

autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^X^E' edit-command-line

if [ -f "$ZDOTDIR/.zshrc.local.zsh" ]; then
  source "$ZDOTDIR/.zshrc.local.zsh"
fi
