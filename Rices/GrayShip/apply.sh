#!/bin/sh

DIR="$(cd "$(dirname "$0")" && pwd)"

remove_symlink() {
    [ -L "$1" ] && rm "$1"
}

# Fuzzel
ln -sfn "$DIR/fuzzel/" "$HOME/.config/"

# Hypr
ln -sfn "$DIR/../_Global/hypr/" "$HOME/.config/"
ln -sfn "$DIR/hypr/decoration.lua" "$DIR/../_Global/hypr/config/"
ln -sfn "$DIR/hypr/wallpaper.png" "$DIR/../_Global/hypr/config/"

# Kitty
remove_symlink "$HOME/.config/kitty"
ln -sfn "$DIR/kitty/" "$HOME/.config/"

# Waybar
ln -sfn "$DIR/../_Global/waybar/" "$HOME/.config/"
ln -sfn "$DIR/waybar/colors.css" "$DIR/../_Global/waybar/"

# Fish
remove_symlink "$HOME/.config/fish"
ln -sfn "$DIR/../_Global/fish/" "$HOME/.config/"
ln -sfn "$DIR/fish/colors.fish" "$DIR/../_Global/fish/"

# Fastfetch
ln -sfn "$DIR/fastfetch/" "$HOME/.config/"

# Restart
hyprctl reload
pkill waybar
pkill mpvpaper
setsid waybar &

awww img "$DIR/hypr/wallpaper.png" --transition-type grow --transition-duration 2 --transition-fps 240
