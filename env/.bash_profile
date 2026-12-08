export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.cargo/bin:$PATH"
export PATH="$(go env GOPATH)/bin:$PATH"
export PATH="/usr/local/go/bin:$PATH"

export EDITOR="nvim"
export MANPAGER='nvim +Man!'
export BROWSER="firefox"
export XDG_SCREENSHOTS_DIR="$HOME/screenshots"
export GRIM_DEFAULT_DIR="$XDG_SCREENSHOTS_DIR"

export FZF_DEFAULT_OPTS_FILE="$HOME/.config/fzf/fzfrc"

[[ ! -d "$XDG_SCREENSHOTS_DIR" ]] && mkdir -p "$XDG_SCREENSHOTS_DIR"

[[ -f "$HOME/.bashrc" ]] && . "$HOME/.bashrc"

if [[ -z $WAYLAND_DISPLAY ]] && [[ -n $XDG_VTNR ]] && [[ $XDG_VTNR -eq 1 ]] ; then
	read -rp "start sway? [y/n] " reply
	if [[ ${reply,,} =~ ^(y|yes)$ ]]; then
		exec sway --unsupported-gpu
	fi
	unset reply
fi

if [[ -z $XDG_RUNTIME_DIR ]]; then
	export XDG_RUNTIME_DIR="/tmp/${UID}-runtime-dir"
	if [[ ! -d $XDG_RUNTIME_DIR ]]; then
		mkdir "${XDG_RUNTIME_DIR}"
		chmod 0700 "${XDG_RUNTIME_DIR}"
	fi
fi

