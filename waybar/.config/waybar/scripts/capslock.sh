#!/usr/bin/env bash
# Prints Waybar JSON: shows "CAPS" while caps lock is on, nothing (hidden) when off.
# Reads the state from Hyprland, so it needs no access to /dev/input.

if hyprctl devices -j | grep -q '"capsLock": true'; then
    echo '{"text": "󰪛 CAPS", "class": "on", "tooltip": "Caps Lock is on"}'
else
    echo '{"text": "", "class": "off"}'
fi
