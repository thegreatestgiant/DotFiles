#!/usr/bin/env bash

# Define the path to the config file
config_file=$HOME/.config/hypr/configs/ENVariables.lua

# Check if the config file exists
if [[ ! -f "$config_file" ]]; then
    echo "Error: Configuration file not found!"
    exit 1
fi

# Extract variable assignments safely without executing Lua calls
config_content=$(grep -E '^[[:space:]]*(edit|term|files|Search_Engine)[[:space:]]*=' "$config_file" | sed 's/[[:space:]]*=[[:space:]]*/=/')

# Source the modified content directly from the variable
eval "$config_content"

# Check if $term is set correctly
if [[ -z "$term" ]]; then
    echo "Error: \$term is not set in the configuration file!"
    exit 1
fi

# Execute accordingly based on the passed argument
launch_files() {
    if [[ -z "$files" ]]; then
        notify-send -u low -i "$HOME/.config/hypr/swaync/images/error.png" "Waybar: files" "Set files in ENVariables.lua or install a default file manager."
        return 1
    fi
    eval "$files &"
}

if [[ "$1" == "--btop" ]]; then
    $term --title btop sh -c 'btop'
elif [[ "$1" == "--nvtop" ]]; then
    $term --title nvtop sh -c 'nvtop'
elif [[ "$1" == "--nmtui" ]]; then
    $term nmtui
elif [[ "$1" == "--term" ]]; then
    $term &
elif [[ "$1" == "--files" ]]; then
    launch_files
else
    echo "Usage: $0 [--btop | --nvtop | --nmtui | --term]"
    echo "--btop       : Open btop in a new term"
    echo "--nvtop      : Open nvtop in a new term"
    echo "--nmtui      : Open nmtui in a new term"
    echo "--term   : Launch a term window"
    echo "--files  : Launch a file manager"
fi
