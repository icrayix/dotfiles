emulate zsh -c "$(direnv export zsh)"

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Set the directory we want to store zinit and plugins
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

# Download Zinit, if it's not there yet
if [ ! -d "$ZINIT_HOME" ]; then
   mkdir -p "$(dirname $ZINIT_HOME)"
   git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

# Source/Load zinit
source "${ZINIT_HOME}/zinit.zsh"

# Add in Powerlevel10k
zinit ice depth=1; zinit light romkatv/powerlevel10k

# Add in zsh plugins
# zsh-vi-mode defaults to lazy init on first prompt, which re-binds keys after
# this file and wipes the ^p/^n and fzf bindings below.
ZVM_INIT_MODE=sourcing
zinit light jeffreytse/zsh-vi-mode
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions
zinit light Aloxaf/fzf-tab
# Must load after every other plugin that defines widgets.
zinit light zsh-users/zsh-syntax-highlighting

# Add in snippets
zinit snippet OMZL::git.zsh
zinit snippet OMZP::command-not-found

# Load completions
autoload -Uz compinit && compinit

zinit cdreplay -q

# Powerlevel10k
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Keybindings
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward

# History
HISTSIZE=5000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

# Completion styling
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no
setopt globdots # include hidden files in fzf-tab
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza --long --header --git --all --icons --group-directories-first --no-user --no-permissions --git-ignore $realpath'
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'eza --long --header --git --all --icons --group-directories-first --no-user --no-permissions --git-ignore $realpath'

# Aliases
alias l="eza --long --header --git --all --icons --group-directories-first --no-user --no-permissions --git-ignore"
alias lg="lazygit"
alias m="make"
alias cat="bat"
alias br="bun run"
alias c="clear"

# Shell integrations
eval "$(fzf --zsh)"
eval "$(zoxide init --cmd cd zsh)"
emulate zsh -c "$(direnv hook zsh)"

alias docker="podman"

export SSH_AUTH_SOCK=~/.1password/agent.sock

# ~/.local/bin is added in .zprofile.
typeset -U path
path=(~/.opencode/bin ~/.bun/bin $path ~/.cargo/bin ~/go/bin)

# Vite+ bin (https://viteplus.dev)
[[ -r ~/.vite-plus/env ]] && . ~/.vite-plus/env
