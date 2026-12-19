# Exports
export PATH="$PATH:/home/wan/.local/bin"
export EZA_COLORS="di=35:ln=92:ex=93:*.rs=31"
export PNPM_HOME="/home/wan/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac

# Sources
source /usr/share/fzf/completion.zsh
source /usr/share/fzf/key-bindings.zsh

# Plugins Zap
[ -f "${XDG_DATA_HOME:-$HOME/.local/share}/zap/zap.zsh" ] && source "${XDG_DATA_HOME:-$HOME/.local/share}/zap/zap.zsh"
plug "zsh-users/zsh-autosuggestions"
plug "zsh-users/zsh-syntax-highlighting"
plug "zsh-users/zsh-history-substring-search"

# Alias Pacman
alias update="sudo pacman -Syu && paru -Syu"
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
alias reload="source ~/.config/zsh/.zshrc"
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
alias fastping="ping -c 100 -s.2"

# Compinit
autoload -Uz compinit
local zcompdump="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompdump-${ZSH_VERSION}"
if [[ -f "$zcompdump" && $(($(date +%s) - $(stat -c %Y "$zcompdump"))) -lt 86400 ]]; then
  compinit -C -d "$zcompdump"
else
  compinit -d "$zcompdump"
fi

# Prompt Themes (clean-detailed, atomic, tokyonight_storm, tokyo, easy-term, gruvbox, broski)
# eval "$(oh-my-posh init zsh --config $HOME/.config/ohmyposh/broski-theme.omp.json)"

# Prompt Starship
#
eval "$(starship init zsh)"

# theFUCK
if (( ${+commands[thefuck]} )); then
  eval "$(thefuck --alias FUCK)"
fi

# Spicetify Update
alias spiceupdate="spicetify update && spicetify restore && spicetify backup && spicetify backup apply"
export PATH=$PATH:/home/wan/.spicetify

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
