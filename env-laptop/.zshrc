eval "$(oh-my-posh init zsh --config $HOME/.config/ohmyposh/titem.toml)"

alias sway="sway --unsupported-gpu"

alias ls="ls --color=auto --group-directories-first -Al"
alias lzg="lazygit"
alias lzd="lazydocker"

alias rzsh="source $HOME/.zshrc"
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
