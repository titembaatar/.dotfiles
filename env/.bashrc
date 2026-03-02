if [[ -f /usr/share/git-core/contrib/completion/git-prompt.sh ]]; then
	source "/usr/share/git-core/contrib/completion/git-prompt.sh"
fi

export GIT_PS1_SHOWDIRTYSTATE=1
export PS1='\[\e[35m\]\u\[\e[0m\] \[\e[34m\]\w\[\e[33m\] $(__git_ps1 " %s")\[\e[0m\] \[\e[36m\];\[\e[0m\] '

alias ls="ls --color=auto --group-directories-first -Al"
alias lzg="lazygit"
alias lzd="lazydocker"

alias rbash="source $HOME/.bashrc"
alias rdns="sudo systemctl restart systemd-resolved"

alias mdu="du -h --max-depth=1 ./"
alias work="cd /mnt/yesugei/souen/ && yazi"

