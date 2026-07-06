
# source /usr/share/blesh/ble.sh
exec zsh
source /usr/share/fzf/key-bindings.bash
source /usr/share/fzf/completion.bash
# If not running interactively, don't do anything (leave this at the top of this file)
[[ $- != *i* ]] && return

# All the default Omarchy aliases and functions# (don't mess with these directly, just overwrite them here!)
source ~/.local/share/omarchy/default/bash/rc

# Add your own exports, aliases, and functions here.
#
# Make an alias for invoking commands you use constantly
# alias p='python'

. "$HOME/.local/share/../bin/env"

#hashing
set -h

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/home/shreyas/anaconda3/bin/conda' 'shell.bash' 'hook' 2> /dev/null)"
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
# <<< conda initialize <<<


#arch btw
#neofetch --ascii_distro archbtw

export PATH=$PATH:/home/shreyas/.spicetify
alias game='sudo tailscale up --reset'
alias college='sudo tailscale up --exit-node=100.79.16.68 --exit-node-allow-lan-access'
alias mint='ssh s@100.79.16.68'
alias tailoff='sudo tailscale down'
alias pbcopy='xclip -selection clipboard'
alias x='codex'
alias anime="viu anilist"

#auto complete
# [[ $PS1 && -f /usr/share/bash-completion/bash_completion ]] && \
#     . /usr/share/bash-completion/bash_completion



# Added by Antigravity CLI installer
export PATH="/home/shreyas/.local/bin:$PATH"
