#!/bin/bash
# monitor-switch.sh — cycles: extend → mirror → laptop only → extend
# Edit MONITOR_* vars to match your setup (run `hyprctl monitors` to check names)

MONITOR_MAIN="eDP-1"        # built-in laptop screen
MONITOR_EXT="HDMI-A-1"      # external (change to DP-1, DP-2, etc.)

MAIN_RES="1920x1080@60"
MAIN_POS="0x0"
MAIN_SCALE="1"

EXT_RES="1920x1080@60"
EXT_POS="1920x0"
EXT_SCALE="1"

STATE_FILE="/tmp/hypr-monitor-state"

current=$(cat "$STATE_FILE" 2>/dev/null || echo "extend")

case "$current" in
  extend)
    # Switch to mirror
    hyprctl keyword monitor "$MONITOR_MAIN,$MAIN_RES,$MAIN_POS,$MAIN_SCALE"
    hyprctl keyword monitor "$MONITOR_EXT,$EXT_RES,$MAIN_POS,$EXT_SCALE"  # same position = mirror
    echo "mirror" > "$STATE_FILE"
    notify-send "Display" "Mirror" -i display
    ;;
  mirror)
    # Switch to laptop only
    hyprctl keyword monitor "$MONITOR_MAIN,$MAIN_RES,$MAIN_POS,$MAIN_SCALE"
    hyprctl keyword monitor "$MONITOR_EXT,disabled"
    echo "laptop" > "$STATE_FILE"
    notify-send "Display" "Laptop only" -i display
    ;;
  laptop)
    # Switch back to extend
    hyprctl keyword monitor "$MONITOR_MAIN,$MAIN_RES,$MAIN_POS,$MAIN_SCALE"
    hyprctl keyword monitor "$MONITOR_EXT,$EXT_RES,$EXT_POS,$EXT_SCALE"
    echo "extend" > "$STATE_FILE"
    notify-send "Display" "Extended" -i display
    ;;
esac
