# TrackPoint Configuration Tool for Wayland

ThinkPad TrackPoint (pointing stick) configuration utility for Wayland/Sway.

## Overview

TUI menu-based tool for configuring TrackPoint settings using `swaymsg` and libinput. Replaces X11 `xinput` approach with Wayland-compatible configuration.

## Requirements

- Sway compositor
- libinput-tools
- jq (for JSON parsing)
- bc (for value calculations)

## Installation

```bash
mkdir -p ~/.config/trackpoint-profiles
cp trackpoint ~/.local/bin/trackpoint-wayland
cp trackpoint-autostart.sh ~/.config/trackpoint-autostart.sh
chmod +x ~/.local/bin/trackpoint-wayland
chmod +x ~/.config/trackpoint-autostart.sh
```

Add to sway config (`~/.config/sway/config`):
```
exec --no-startup-id ~/.config/trackpoint-autostart.sh
```

## Usage

```bash
trackpoint-wayland    # Interactive TUI menu
```

### Menu Options

| Option | Description |
|--------|-------------|
| 1 | Pointer Speed (1-10) |
| 2 | Scroll Speed (1-10) |
| 3 | Acceleration (0-100) |
| 4 | Toggle Natural Scroll |
| 5 | Apply Settings (immediate) |
| 6 | Save Configuration (for autostart) |
| 7 | Save Profile |
| 8 | Load Profile |
| 9 | Delete Profile |
| 0 | Exit |

## Value Mapping

| User Scale | libinput Value |
|------------|----------------|
| Pointer 1-10 | accel_speed -1.0 to 1.0 |
| Scroll 1-10 | scroll_factor 0.1 to 2.0 |
| Default (5) | 0.0 / 1.0 |

## Files

| Path | Purpose |
|------|---------|
| `~/.config/trackpoint.conf` | Current saved configuration |
| `~/.config/trackpoint-autostart.sh` | Autostart script |
| `~/.config/trackpoint-profiles/*.conf` | Saved named profiles |

## Device Info

- **Device ID**: `2:10:TPPS/2_IBM_TrackPoint`
- **Type**: pointer
- **Scroll Method**: on_button_down (middle button)

## Manual Commands

```bash
# View current settings
swaymsg -t get_inputs | jq '.[] | select(.name | contains("TrackPoint"))'

# Set pointer speed
swaymsg input "2:10:TPPS/2_IBM_TrackPoint" accel_speed 0.5

# Set natural scroll
swaymsg input "2:10:TPPS/2_IBM_TrackPoint" natural_scroll enabled

# Set scroll factor
swaymsg input "2:10:TPPS/2_IBM_TrackPoint" scroll_factor 1.5
```

## License

MIT