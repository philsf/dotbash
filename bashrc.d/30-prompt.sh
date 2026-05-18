########################################################
# 30-prompt.sh - set up a git-aware PS1 prompt
# Obs: N/A
########################################################

## Git CLI integration

## Byobu integration - disabled in 2026
# [ -r "$HOME/.byobu/prompt" ] && . "$HOME/.byobu/prompt"

# git integration with bash prompt (2016-07-27)
if [ -f /etc/bash_completion.d/git-prompt ]; then
    . /etc/bash_completion.d/git-prompt
    export GIT_PS1_SHOWDIRTYSTATE=1

    # Apply color unless terminal is explicitly 'dumb'
    if [ "$TERM" != "dumb" ]; then
        # colored git prompt (2018-07-19)
        export PS1='\[\e]0;\u@\h: \w\a\]${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]$(__git_ps1 " (%s)")\$ '
    else
        # uncolored git prompt for 'dumb' TERMs (2026-05-17)
        export PS1='${debian_chroot:+($debian_chroot)}\u@\h:\w$(__git_ps1 " (%s)")\$ '
    fi
else
    # Local fallback if git-prompt is missing entirely (2026-05-17)
    if [ "$TERM" != "dumb" ]; then
	# colored prompt by default
	export PS1='${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
    else
	# uncolored prompt for 'dumb' TERMs
	export PS1='${debian_chroot:+($debian_chroot)}\u@\h:\w\$ '
    fi
fi
