#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '

if [[ -e "/bin/lsd" && ! -f "/tmp/nonerdfont" ]]; then
  alias ls="lsd"
  alias tree="lsd --tree"
fi

export EDITOR="nvim"
export MANPAGER="less"
export MANWIDTH=80
which vi &> /dev/null && export EDITOR="vi"
which vim &> /dev/null && export EDITOR="vim"
which nvim &> /dev/null && export EDITOR="nvim" && export MANPAGER="nvim +Man!"

alias v="$EDITOR"

alias c="clear"

alias ts="tmux-sessionizer"

alias windows="sudo grub-reboot 4; sudo reboot now"

alias copy="wl-copy"

alias yay="yay --answerclean None --answerdiff None"

alias open="xdg-open"

alias hyprctl="hyprctl -i 0"

export PATH="$PATH:$HOME/.local/bin"
export PATH="$PATH:/usr/scripts"
export PATH="$PATH:$HOME/.local/share/applications"
export PATH="$PATH:$HOME/.local/kitty.app/bin"
export PATH="$PATH:$HOME/.dotfiles/scripts"
export PATH="$PATH:$HOME/.cargo/bin"
export PATH="$PATH:$HOME/.cargo/env"
export PATH="$PATH:$HOME/.local/share/emsdk"
export PATH="$PATH:$HOME/.local/share/emsdk/upstream/emscripten"

export XDG_CONFIG_HOME="$HOME/.config"
export XDG_PICTURES_DIR="$HOME/Pictures"
export GRIM_DEFAULT_DIR="$HOME/Pictures/Screenshots"

export BC_ENV_ARGS="$HOME/.dotfiles/bc"

export TZ="America/New_York"

export MC="$HOME/.local/share/PandoraLauncher/instances"
export END="$HOME/.local/share/endian"

# java stuff
export CLASSPATH=build/classes/java/main/
alias gradlew="bash gradlew"

export EMSDK=$HOME/.local/share/emsdk
export EMSDK_NODE=$HOME/.local/share/emsdk/node/22.16.0_64bit/bin/node

# this is a little hack to stop ctrl-d from closing the terminal
export IGNOREEOF=32767

if [ -e $HOME/.dotfiles/lbashrc ]; then
  source $HOME/.dotfiles/lbashrc
fi

if [ ! -e /tmp/.sbashrcWasRan ]; then
  touch /tmp/.sbashrcWasRan
  if [ -e $HOME/.dotfiles/lsbashrc ]; then
    source $HOME/.dotfiles/lsbashrc # for local startup
  fi
  if [ -e $HOME/.dotfiles/sbashrc ]; then
    source $HOME/.dotfiles/sbashrc # startup for all machines
  fi
fi

# python stuff
source venv/bin/activate &> /dev/null

. $HOME/.deno/env &> /dev/null

clear() {
    command clear
    printf "\033[999;1H\e[0;90m$(whoami)@$(cat /etc/hostname)\n"
}

printf "...\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n"
bash "$HOME/.dotfiles/scripts/bashwelcome.sh"

eval "$(oh-my-posh init bash --strict --config "$HOME/.dotfiles/colin.omp.json")" &> /dev/null


#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"
source /home/colin/.local/share/bash-completion/completions/deno.bash &> /dev/null
