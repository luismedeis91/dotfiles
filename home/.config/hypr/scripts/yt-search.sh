#!/bin/bash

CSS="$HOME/.config/wofi/yt-style.css"
WOFI_CONFIG="$HOME/.config/wofi/config"

# Aumentamos a largura para 902 e a altura para 400
query=$(wofi --dmenu --prompt "Buscar no YouTube..." --width 902 --height 400 --location center --style "$CSS" --conf "$WOFI_CONFIG")

if [ -z "$query" ]; then
    exit 0
fi

query_encoded=$(echo "$query" | sed 's/ /+/g')
xdg-open "https://www.youtube.com/results?search_query=$query_encoded"
