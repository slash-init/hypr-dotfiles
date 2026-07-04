# Fish Shell Configuration

set -g fish_greeting ""

# Environment
set -gx EDITOR nvim
set -gx VISUAL nvim
set -gx TERMINAL kitty
set -gx BROWSER firefox
set -gx MANPAGER "sh -c 'col -bx | bat -l man -p'"

# XDG directories
set -gx XDG_CONFIG_HOME $HOME/.config
set -gx XDG_DATA_HOME $HOME/.local/share
set -gx XDG_CACHE_HOME $HOME/.cache
set -gx XDG_STATE_HOME $HOME/.local/state

# Path additions
fish_add_path $HOME/.local/bin
fish_add_path $HOME/.cargo/bin

# Zoxide (frecency-based cd replacement)
zoxide init fish | source

# FZF (Catppuccin Mocha theme)
set -gx FZF_DEFAULT_OPTS "\
    --color=bg+:#313244,bg:#1e1e2e,spinner:#cba6f7,hl:#f38ba8 \
    --color=fg:#cdd6f4,header:#f38ba8,info:#cba6f7,pointer:#cba6f7 \
    --color=marker:#a6e3a1,fg+:#cdd6f4,prompt:#cba6f7,hl+:#f38ba8 \
    --color=selected-bg:#45475a \
    --border=rounded --border-label-pos=0 \
    --preview-window='border-rounded' \
    --prompt='  ' --pointer='▶' --marker='✓' \
    --separator='─' --scrollbar='│'"

fzf --fish | source

# Starship
starship init fish | source

# Aliases
alias ls "eza --icons --group-directories-first"
alias ll "eza --icons --group-directories-first -la"
alias lt "eza --icons --tree --level=2"
alias cat "bat --style=auto"
alias grep "rg"
alias find "fd"
alias df "duf"
alias top "btop"
alias cd "z"

# Git shortcuts
alias gs "git status -sb"
alias ga "git add"
alias gc "git commit"
alias gp "git push"
alias gl "git log --oneline -15"
alias gd "git diff"

# Quick config access
alias hc "$EDITOR ~/.config/hypr/hyprland.conf"
alias kc "$EDITOR ~/.config/kitty/kitty.conf"
alias fc "$EDITOR ~/.config/fish/config.fish"
alias sc "$EDITOR ~/.config/starship.toml"

# System
alias update "sudo pacman -Syu"
alias cleanup "sudo pacman -Rns (pacman -Qdtq)"
alias fetch "fastfetch"

# Interactive startup
if status is-interactive
    fastfetch
end
