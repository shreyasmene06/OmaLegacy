# Vertex AI
export GOOGLE_CLOUD_PROJECT=project-e1ba5d19-c6d2-4ef6-a4e
export VERTEX_LOCATION=us-central1

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
typeset -g POWERLEVEL9K_INSTANT_PROMPT=quiet
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="agnoster"

plugins=(git)

source $ZSH/oh-my-zsh.sh

# ---- Environment (from omarchy defaults) ----
export SUDO_EDITOR="$EDITOR"
export BAT_THEME=ansi
export MANROFFOPT="-c"
export MANPAGER="sh -c 'col -bx | bat -l man -p'"

export OMARCHY_PATH=$HOME/.local/share/omarchy
export PATH=$OMARCHY_PATH/bin:$PATH:$HOME/.local/bin

. "$HOME/.local/share/../bin/env"

# ---- History ----
HISTSIZE=32768
SAVEHIST=32768
setopt histappend
setopt sharehistory
setopt extendedhistory

# ---- Aliases & Functions (ported from omarchy defaults) ----
if command -v eza &> /dev/null; then
  alias ls='eza -lh --group-directories-first --icons=auto'
  alias lsa='ls -a'
  alias lt='eza --tree --level=2 --long --icons --git'
  alias lta='lt -a'
fi

if [[ "$TERM" == "xterm-kitty" ]]; then
  alias ff="fzf --preview 'case \$(file --mime-type -b {}) in image/*) kitty icat --clear --transfer-mode=memory --stdin=no --place=\${FZF_PREVIEW_COLUMNS}x\${FZF_PREVIEW_LINES}@0x0 {} ;; *) bat --style=numbers --color=always {} ;; esac'"
else
  alias ff="fzf --preview 'bat --style=numbers --color=always {}'"
fi
alias eff='$EDITOR "$(ff)"'
sff() { if [ $# -eq 0 ]; then echo "Usage: sff <destination> (e.g. sff host:/tmp/)"; return 1; fi; local file; file=$(find . -type f -printf '%T@\t%p\n' | sort -rn | cut -f2- | ff) && [ -n "$file" ] && scp "$file" "$1"; }

if command -v zoxide &> /dev/null; then
  alias cd="zd"
  zd() {
    if (( $# == 0 )); then
      builtin cd ~ || return
    elif [[ -d $1 ]]; then
      builtin cd "$1" || return
    else
      if ! z "$@"; then
        echo "Error: Directory not found"
        return 1
      fi
      printf "\U000F17A9 "
      pwd
    fi
  }
fi

open() (
  xdg-open "$@" >/dev/null 2>&1 &
)

alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

alias c='opencode'
alias cx='printf "\033[2J\033[3J\033[H" && claude --permission-mode bypassPermissions'
alias d='docker'
alias r='rails'
alias t='tmux attach || tmux new -s Work'
alias ic='tdl c'
alias ix='tdl cx'
alias icx='tdl c cx'
n() { if [ "$#" -eq 0 ]; then command nvim . ; else command nvim "$@"; fi; }

alias g='git'
alias gcm='git commit -m'
alias gcam='git commit -a -m'
alias gcad='git commit -a --amend'

compress() { tar -czf "${1%/}.tar.gz" "${1%/}"; }
alias decompress="tar -xzf"

for f in $OMARCHY_PATH/default/bash/fns/*; do source "$f"; done

# ---- Tool init (zsh variants) ----
if command -v mise &> /dev/null; then
  eval "$(mise activate zsh)"
fi

if command -v starship &> /dev/null; then
  eval "$(starship init zsh)"
fi

if command -v zoxide &> /dev/null; then
  eval "$(zoxide init zsh)"
fi

if command -v fzf &> /dev/null; then
  source /usr/share/fzf/completion.zsh 2>/dev/null
  source /usr/share/fzf/key-bindings.zsh 2>/dev/null
fi

# ---- Conda (zsh) ----
__conda_setup="$('/home/shreyas/anaconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/home/shreyas/anaconda3/etc/profile.d/conda.sh" ]; then
        . "/home/shreyas/anaconda3/etc/profile.d/conda.sh"
    else
        export PATH="/home/shreyas/anaconda3/bin:$PATH"
    fi
fi
unset __conda_setup

# ---- Personal aliases ----
alias sound-fix='systemctl --user restart pipewire pipewire-pulse wireplumber && sleep 1 && pactl set-default-sink alsa_output.pci-0000_00_1f.3-platform-skl_hda_dsp_generic.HiFi__Speaker__sink'
export PATH=$PATH:/home/shreyas/.spicetify
alias game='sudo tailscale up --reset'
alias college='sudo tailscale up --exit-node=100.79.16.68 --exit-node-allow-lan-access'
alias mint='ssh s@100.79.16.68'
alias tailoff='sudo tailscale down'
alias pbcopy='xclip -selection clipboard'
alias x='codex'
alias anime="viu anilist"
alias chori='~/.local/bin/zoom-video-bg'
alias chorik='pkill -F /tmp/chori-daemon.pid 2>/dev/null; pkill -f "ffmpeg.*video10" 2>/dev/null; rm -f /tmp/chori-daemon.pid; echo "stopped"'
alias choris='~/.local/bin/choris'
alias brotato='flatpak run --command=bottles-cli com.usebottles.bottles run --bottle "RDR 2" --executable "/home/shreyas/Downloads/archives/Brotato.v1.1.15.3/Brotato/Brotato.exe"'

# Powerlevel10k
source ~/powerlevel10k/powerlevel10k.zsh-theme
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Run once on first prompt to avoid P10k instant prompt warning
__pokemon_once() { pokemon-colorscripts -r --no-title; precmd_functions=(${(@)precmd_functions:#__pokemon_once}); }
precmd_functions+=(__pokemon_once)




# Added by Antigravity CLI installer
export PATH="/home/shreyas/.local/bin:$PATH"
