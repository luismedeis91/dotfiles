#!/bin/bash

# Define the Wofi Style (Using your anime background)
CSS="$HOME/.config/wofi/yt-style.css"

# Menu Options
options="🚀 Connect (Fastest)\n🇺🇸 USA\n🇳🇱 Netherlands\n🇯🇵 Japan\n🛑 Disconnect\n📊 Status"

chosen=$(echo -e "$options" | wofi --dmenu --prompt "Proton VPN Control" --width 902 --height 400 --style "$CSS")

case $chosen in
    "🚀 Connect (Fastest)")
        notify-send "Proton VPN" "Finding fastest server..." -i network-vpn
        protonvpn-cli c --fast
        ;;
    "🇺🇸 USA")
        notify-send "Proton VPN" "Connecting to US..." -i network-vpn
        protonvpn-cli c --cc US
        ;;
    "🇳🇱 Netherlands")
        notify-send "Proton VPN" "Connecting to NL..." -i network-vpn
        protonvpn-cli c --cc NL
        ;;
    "🇯🇵 Japan")
        notify-send "Proton VPN" "Connecting to JP..." -i network-vpn
        protonvpn-cli c --cc JP
        ;;
    "🛑 Disconnect")
        protonvpn-cli d
        notify-send "Proton VPN" "Disconnected" -i network-offline
        ;;
    "📊 Status")
        status=$(protonvpn-cli s)
        notify-send "Proton VPN Status" "$status" -i network-transmit-receive
        ;;
esac
