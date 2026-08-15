########################################################
# 20-aliases.sh - set up shell aliases for commands
# Obs: environment colors are defined in 10- for pagers and 30- for the prompt
########################################################

# Color logic (survives 24.04 to 26.04 differences)
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    alias grep='grep --color=auto'
    alias egrep='egrep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias zgrep='zgrep --color=auto'
    alias ip='ip --color=auto'
    alias diff='diff --color=auto'
fi

# Standard overrides
alias ll="ls -lh"
alias la='ls -A'
alias l='ls -CF'
alias df="df -h"
alias du="du -h"
alias free='free -h'
alias cp="cp -i"
alias mv="mv -i"
alias rm="rm -i"
alias tailf="tail -f"

# Custom workflow aliases
alias s-ag='eval $(ssh-agent -t 6m); ssh-add'
alias o='xdg-open'
alias start='xdg-open'
alias alert='notify-send -i gnome-terminal "[$?] $(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/;\s*alert$//'\'')"'

# Fix locate in encrypted homedir (2015-08-06) with a local db
# Fix: using fscrypt instead of ecryptfs (2025-10-21)
# Locate subsystem (fscrypt target)
alias locate='locate -d /var/cache/locate/locatedb:$HOME/usr/locatedb'

## updatedb converted into a script in ~/bin to add prunefs on FUSE fs's (2026-08-14)
# alias updatedb-home="updatedb --localpaths=$HOME --output=$HOME/usr/locatedb"
