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
