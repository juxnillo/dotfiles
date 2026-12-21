# Exports
typeset -U path
export EZA_COLORS="di=35:ln=92:ex=93:*.rs=31"
export PNPM_HOME="/home/wan/.local/share/pnpm"
path=("$PNPM_HOME" $path "$HOME/.local/bin")

# Sources
source /usr/share/fzf/completion.zsh
source /usr/share/fzf/key-bindings.zsh

# Plugins Zap
[ -f "${XDG_DATA_HOME:-$HOME/.local/share}/zap/zap.zsh" ] && source "${XDG_DATA_HOME:-$HOME/.local/share}/zap/zap.zsh"
plug "zsh-users/zsh-autosuggestions"
plug "zsh-users/zsh-history-substring-search"
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down
bindkey '^[OA' history-substring-search-up
bindkey '^[OB' history-substring-search-down

# Alias Pacman
alias update="paru -Syu"
alias pac="sudo pacman -S"
alias yeet="sudo pacman -Rns"
alias pacls="pacman -Q"
alias aurls="pacman -Qm"
alias yay="paru"
alias orphan="pacman -Qdtq"
alias killorphan="sudo pacman -Qtdq | sudo pacman -Rns -"

# Archivos & procesos
alias c="clear"
alias ls='eza --icons --color=always --group-directories-first'
alias ll='eza -alF --icons --color=always --group-directories-first'
alias la='eza -a --icons --color=always --group-directories-first'
alias l='eza -F --icons --color=always --group-directories-first'
alias l.='eza -a | grep -E "^\."'
alias untar="tar -zxvf"
alias lobby="rm -rf"
alias fuckoff="pkill -u"
alias reload="exec zsh"
alias mkdir="mkdir -pv"
alias mount="mount | column -t"
alias ..="cd .."
alias ff="fastfetch"

# Flatpak
alias upak="flatpak update"
alias pak="flatpak install"
alias rmpak="flatpak uninstall"
alias lspak="flatpak list"

# Git
alias gc="git clone"
alias gst="git status"
alias ga="git add"
alias gall="git add -A"
alias gcm="git commit -m"
alias gp="git push"
alias gl="git pull"

# VPN
alias vpnon="sudo wg-quick up proton"
alias vpnoff="sudo wg-quick down proton"
alias ping="ping -c 5"
alias fastping="/usr/bin/ping -i 0.2 -c 100"

# Compinit
autoload -Uz compinit
zmodload zsh/datetime zsh/stat 2>/dev/null
local zcompdump="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompdump-${ZSH_VERSION}"
mkdir -p "${zcompdump:h}"
local -a zstat_out
if [[ -f "$zcompdump" ]] && zstat -A zstat_out +mtime -- "$zcompdump" 2>/dev/null && (( EPOCHSECONDS - zstat_out[1] < 86400 )); then
  compinit -C -d "$zcompdump"
else
  compinit -d "$zcompdump"
fi

# Prompt Themes (clean-detailed, atomic, tokyonight_storm, tokyo, easy-term, gruvbox, broski)
# eval "$(oh-my-posh init zsh --config $HOME/.config/ohmyposh/broski-theme.omp.json)"

# Prompt Starship
#
eval "$(starship init zsh)"

# theFUCK (carga diferida)
if (( ${+commands[thefuck]} )); then
  FUCK() {
    unset -f FUCK
    eval "$(thefuck --alias FUCK)"
    FUCK "$@"
  }
fi

# Spicetify Update
alias spiceupdate="spicetify update && spicetify restore && spicetify backup && spicetify backup apply"
[[ -d "$HOME/.spicetify" ]] && path+=("$HOME/.spicetify")

# WGET
alias wget="wget --hsts-file=$XDG_DATA_HOME/wget-hsts"

# Android
alias adb="HOME="$XDG_DATA_HOME"/android /usr/bin/adb"

# Histfile config
export HISTFILE="$XDG_CONFIG_HOME/zsh/.zsh_history"
export HISTSIZE=10000
export SAVEHIST=10000
setopt EXTENDED_HISTORY
setopt INC_APPEND_HISTORY

# Syntax highlighting (debe cargarse al final)
plug "zsh-users/zsh-syntax-highlighting"
