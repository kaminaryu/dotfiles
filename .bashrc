#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# for pipx
export PATH="$PATH:/home/napsta/.local/bin"

# play station or wtver
PS1='\e[35m \n\u\e[0m@\e[36m\h \e[0m[\e[32m\w\e[0m] \e[0m\n╰─> '

# QoL
alias ls='ls -l --color=auto'
# alias ln='ls --color=none'
alias la='ls -A --color=auto'
alias grep='grep --color=auto'
alias bat='cat /sys/class/power_supply/BAT0/capacity'
alias cls='clear'
# alias fixaudio='sudo modprobe snd_hda_intel' # audio is retarded dawg
# alias crun='make; ./main' # cmake, for what-todo ussually    -- # 1/1/26 why tf did i make ts dawg 

# Trash-cli
alias ts="trash-put"
alias tl="trash-list | sort"
alias te="trash-empty"
alias rm="rm -i" # saety measures

# fun stuffs
alias kys='shutdown now'
alias bye='reboot'
alias cmatrix='cmatrix -C magenta'
alias rain='terminal-rain'
alias htop='echo bro, use btm instead'

# bash stuffs
alias saucebash='source ~/.bashrc'
alias editbash='nvim ~/.bashrc'

# grub stuffs
alias editgrub='sudo nvim /etc/default/grub'
alias mkgrub='sudo grub-mkconfig -o /boot/grub/grub.cfg'
alias rebootwin='sudo grub-reboot 2 && sudo reboot'
alias reboot-win='sudo grub-reboot 2 && sudo reboot'
alias reboot-windows='sudo grub-reboot 2 && sudo reboot'

# moutns
alias mntwin='sudo mount PARTUUID=1098ee1a-cab3-431c-97db-b3dd89ee5b9b /mnt/windows'
alias umntwin='sudo umount /mnt/windows'

# networking
alias iium-auto='nmcli connection modify "iium-student" connection.autoconnect'

# projects
alias ibazaar='cd ~/codes/projects/DeTA/i_bazaar/'
alias bucava='cd ~/codes/projects/DeTA/bucava/'
alias nova='cd ~/codes/projects/nova/'
alias jammers='cd ~/codes/projects/jammers/'
alias alris='cd ~/codes/projects/alris/'

# forbidden command
alias GuessWhoGotHisPower="read -p 'Are you sure? ' && kitty +kitten icat ~/Pictures/rusure.png"

# dotfile git
alias dot-git="git --git-dir=$HOME/.dotfiles --work-tree=$HOME"


# audio multiplayer
alias unload-multiaudio="pactl unload-module module-combine-sink"
alias load-multiaudio="pactl load-module module-combine-sink sink_name=combined slaves=$(pactl list short sinks | awk '{print $2}' | paste -sd, -)"

export JAVA_HOME=/usr/lib/jvm/java-17-openjdk
export PATH=$PATH:$JAVA_HOME/bin
export ANDROID_HOME=$HOME/Android/Sdk
export PATH=$PATH:$ANDROID_HOME/tools/bin
export PATH=$PATH:$ANDROID_HOME/platform-tools
export PATH=$PATH:$ANDROID_HOME/emulator
export PATH=$PATH:$HOME/flutter/bin
export PATH="$PATH":"$HOME/.pub-cache/bin"
export PATH=$PATH:$ANDROID_HOME/cmdline-tools/latest/bin
export PATH="$PATH:$HOME/.dotnet/tools"

# opencode
export PATH=/home/napsta/.opencode/bin:$PATH
