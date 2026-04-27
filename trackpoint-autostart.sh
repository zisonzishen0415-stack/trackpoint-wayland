#!/bin/bash

# TrackPoint Autostart for Sway
# Applies saved TrackPoint settings on session start

CONFIG_FILE="$HOME/.config/trackpoint.conf"
DEVICE_ID="2:10:TPPS/2_IBM_TrackPoint"

apply_trackpoint_settings() {
    if [ -f "$CONFIG_FILE" ]; then
        source "$CONFIG_FILE"
        
        # Pointer speed: 1-10 → -1.0 to 1.0
        accel_speed=$(echo "scale=2; ($POINTER - 5) * 0.2" | bc)
        
        # Scroll factor: 1-10 → 0.1 to 2.0
        scroll_factor=$(echo "scale=2; $SCROLL * 0.2" | bc)
        
        swaymsg input "$DEVICE_ID" accel_speed "$accel_speed" 2>/dev/null
        swaymsg input "$DEVICE_ID" scroll_factor "$scroll_factor" 2>/dev/null
        
        if [ "$NATURAL_SCROLL" = "1" ]; then
            swaymsg input "$DEVICE_ID" natural_scroll enabled 2>/dev/null
        else
            swaymsg input "$DEVICE_ID" natural_scroll disabled 2>/dev/null
        fi
        
        echo "TrackPoint settings applied (Wayland)"
    fi
}

apply_trackpoint_settings