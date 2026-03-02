export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.cargo/bin:$PATH"
export PATH="$HOME/.opencode/bin:$PATH"
export PATH="/usr/local/go/bin:$PATH"

export EDITOR="nvim"
export BROWSER="firefox"
export XDG_SCREENSHOTS_DIR="$HOME/screenshots"
export GRIM_DEFAULT_DIR="$XDG_SCREENSHOTS_DIR"

export FZF_DEFAULT_OPTS='
  --color=fg:-1,fg+:#90bbaa,bg:-1,bg+:#21362d
  --color=hl:#f0c3cb,hl+:#ff6b6b,info:#afaf87,marker:#2b879e
  --color=prompt:#f0c3cb,spinner:#d5b3e5,pointer:#d5b3e5,header:#87afaf
  --color=border:#2d493d,label:#aeaeae,query:#d9d9d9
  --padding="1" --prompt="; " --marker="&" --pointer="*"'

[[ ! -d "$XDG_SCREENSHOTS_DIR" ]] && mkdir -p "$XDG_SCREENSHOTS_DIR"

if [[ -z $WAYLAND_DISPLAY ]] && [[ -n $XDG_VTNR ]] && [[ $XDG_VTNR -eq 1 ]] ; then
    exec sway --unsupported-gpu
fi
