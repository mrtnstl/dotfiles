# ~/.bashrc: executed by bash(1) for non-login shells.
# see /usr/share/doc/bash/examples/startup-files (in the package bash-doc)
# for examples

# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

# don't put duplicate lines or lines starting with space in the history.
# See bash(1) for more options
HISTCONTROL=ignoreboth

# append to the history file, don't overwrite it
shopt -s histappend

# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)
HISTSIZE=10000
HISTFILESIZE=2000

# search history by what you've typed so far
bind '"\e[A": history-search-backward'
bind '"\e[B": history-search-forward'

# check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
shopt -s checkwinsize

# If set, the pattern "**" used in a pathname expansion context will
# match all files and zero or more directories and subdirectories.
#shopt -s globstar

# make less more friendly for non-text input files, see lesspipe(1)
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# set variable identifying the chroot you work in (used in the prompt below)
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi

# prompt: user@host, directory, and Git branch/status when available
if [ -r /usr/lib/git-core/git-sh-prompt ]; then
    . /usr/lib/git-core/git-sh-prompt
elif [ -r /usr/share/git/completion/git-prompt.sh ]; then
    . /usr/share/git/completion/git-prompt.sh
fi

export GIT_PS1_SHOWDIRTYSTATE=1

prompt_user_host='\u@\h'
prompt_dir='\w'
prompt_git=''

if declare -F __git_ps1 >/dev/null; then
    prompt_git='$(__git_ps1 " (%s)")'
fi

# Use colors only when the terminal supports them.
if [ -n "$TERM" ] && [ "$TERM" != dumb ] &&
   command -v tput >/dev/null 2>&1 &&
   tput setaf 1 >/dev/null 2>&1; then
    prompt_user_host='\[\033[01;32m\]\u@\h\[\033[00m\]'
    prompt_dir='\[\033[01;34m\]\w\[\033[00m\]'
    if declare -F __git_ps1 >/dev/null; then
        prompt_git='\[\033[01;33m\]$(__git_ps1 " (%s)")\[\033[00m\]'
    fi
fi

PS1="${prompt_user_host}:${prompt_dir}${prompt_git}\\$ "

# Set the terminal title where supported. This does not affect the prompt text.
case "$TERM" in
    xterm*|rxvt*)
        PS1="\[\e]0;\${debian_chroot:+(\$debian_chroot)}\u@\h: \w\a\]$PS1"
        ;;
esac

unset prompt_user_host prompt_dir prompt_git

# enable programmable completion features
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

# enable color support of ls and also add handy aliases
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    alias dir='dir --color=auto'
    alias vdir='vdir --color=auto'

    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi

alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

alias q='exit'
alias c='clear'
alias ..='cd ..'
alias ...='cd ..; cd ..'
alias ....='cd ..; cd ..; cd ..'

# git aliases
alias g='git'
alias gst='git status'
alias gcom='git commit'
alias gcomm='git commit -m'
alias gcl='git clone'
alias gstsh='git stash'
alias glog='git log --oneline --graph --decorate --all'
alias gau='git add -u'

# PATH
export PATH="$PATH:$HOME/.local/bin"

# editor
export VISUAL='/usr/bin/nano'
export EDITOR='/usr/bin/nano'
# set editor to code if available
if [[ -x '/usr/bin/code' ]]; then
    export VISUAL='/usr/bin/code --wait'
    export EDITOR='/usr/bin/code --wait'
fi

# colored GCC warnings and errors
export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'
