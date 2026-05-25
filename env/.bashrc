USER_HOME=$(getent passwd 1000 | cut -d: -f6)
BASH_FN=$USER_HOME/.config/bash/functions
[[ -f  $BASH_FN ]] && . "$BASH_FN"

__prompt_command() {
	local git_prompt
	git_prompt=$(get_git_prompt)
	if (($(id -u) == 0)); then
		PS1="${RE}\u${NC} ${BU}\w${NC} ${git_prompt}${CY}%${NC} "
	else
		PS1="${MA}\u${NC} ${BU}\w${NC} ${git_prompt}${CY}\$${NC} "
	fi
}

PROMPT_COMMAND=__prompt_command

alias sway="sway --unsupported-gpu"

alias ls="ls --color=auto"
alias ll="ls --color=auto --group-directories-first -Al"
alias lzg="lazygit"
alias lzd="lazydocker"

alias rbash=". ~/.bashrc && . ~/.bash_profile"
alias rdns="sudo systemctl restart systemd-resolved"

alias mdu="du -h --max-depth=1 ./"
alias cdwork="cd /mnt/yesugei/souen/ && yazi"

alias gcl="git clone"
alias gs="git status --short"
alias gco="git checkout"
alias gap="git add --patch"
alias gc="git commit"
alias gp="git push"
alias gu="git pull"
alias gd="git diff"
alias gl="git log --all --graph --pretty=format:'%C(magenta)%h %C(white) %an %ar%C(auto) %D%n%s%n'"
