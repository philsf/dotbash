########################################################
# 10-env.sh - setup environment variables and colors
# Obs: N/A
########################################################

export DOC_ROOT="$HOME/doutorado"
export BEAST="$DOC_ROOT/usr/BEAST/beast-latest"
export TREESTAT="$DOC_ROOT/usr/BEAST/treestat-latest"
export TRACER="$DOC_ROOT/usr/BEAST/tracer-latest"

## Debian-related environment vars (2013-10-25; updated 2026-05-20)
export DEBFULLNAME="Felipe Figueiredo"
export DEBEMAIL="philsf79@gmail.com"

# Alias hub (for git) (2016-01-23)
if command -v hub >/dev/null 2>&1; then
    eval "$(hub alias -s)"
fi

# Pager (less/man) UI Colors - from byobu settigns in ~/.byobu/
export LESS_TERMCAP_mb=$(printf '\e[01;31m')       # blinking mode – red
export LESS_TERMCAP_md=$(printf '\e[01;38;5;180m') # double-bright mode – bold light orange
export LESS_TERMCAP_me=$(printf '\e[0m')           # turn off appearance modes
export LESS_TERMCAP_se=$(printf '\e[0m')           # leave standout mode
export LESS_TERMCAP_so=$(printf '\e[03;38;5;202m') # standout mode – orange highlight
export LESS_TERMCAP_ue=$(printf '\e[0m')           # leave underline mode
export LESS_TERMCAP_us=$(printf '\e[04;38;5;139m') # underline mode – underline aubergine
