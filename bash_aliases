###########
#
# Aliases
alias ls="ls --color"
alias ll="ls -lh"
alias df="df -h"
alias du="du -h"

alias  grep='grep --color=auto'
alias egrep='egrep --color=auto'
alias fgrep='fgrep --color=auto'
alias zgrep='zgrep --color=auto'

alias cp="cp -i"
alias mv="mv -i"
alias rm="rm -i"

alias tailf="tail -f"

# set PATH so it includes user's private bin if it exists
if [ -d ~/bin ] ; then
    PATH=~/bin:"${PATH}"
fi

if [ -d ~/usr/bin ] ; then
    PATH=~/usr/bin:"${PATH}"
fi

if [ -d ~/doutorado/bin ] ; then
    PATH=~/doutorado/bin:"${PATH}"
fi

export PATH
export DOC_ROOT=~/doutorado
export BEAST=$DOC_ROOT/usr/BEAST/beast-latest
export TREESTAT=$DOC_ROOT/usr/BEAST/treestat-latest
export TRACER=$DOC_ROOT/usr/BEAST/tracer-latest
#export PERL5LIB=$DOC_ROOT/usr/perl

#alias elinks='TERM=xterm elinks'

alias s-ag='eval `ssh-agent -t 6m`; ssh-add'
alias o='xdg-open'
alias start='xdg-open'
alias alert='notify-send -i gnome-terminal \
 "[$?] $(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/;\s*alert$//'\'')"'

## Debian-related environment vars (2013-10-25)
EMAIL="philsf79@gmail.com"
DEBEMAIL="Felipe Figueiredo <philsf79@gmail.com>"
export EMAIL DEBEMAIL

#export LANG="pt_BR.UTF-8"
#export LANGUAGE="pt_BR.UTF-8"

## Fix locate in encrypted homedir (2015-08-06) with a local db
alias updatedb-home="updatedb --localpaths=$HOME --output=$HOME/usr/locatedb"
## Fix: using fscrypt instead of ecryptfs (2025-10-21)
# export LOCATE_PATH=$HOME/usr/mlocate.db:$LOCATE_PATH # not needed anymore
alias locate='locate -d /var/cache/locate/locatedb:$HOME/usr/locatedb'

## Alias hub (for git) (2016-01-23)
eval "$(hub alias -s)"

## git integration with bash prompt (2016-07-27)
. /etc/bash_completion.d/git-prompt
export GIT_PS1_SHOWDIRTYSTATE=1
# (2018-07-19)
export PS1=${PS1%???}$(__git_ps1 " (%s) ")\$
export PS1='\w$(__git_ps1 " (%s)")\$ '
export PS1='\[\e]0;\u@\h: \w\a\]${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]$(__git_ps1 " (%s)")\$ '

