# Force Boost Scripts Documentation

## Overview
These scripts provide temporary performance boosting capabilities for when you need maximum performance on battery power (except when battery is below 15%). The boost remains active until system shutdown or until the boost is manually disabled.

## Scripts Included

### 1. force-boost
Activates maximum performance mode on battery power.

**Features:**
- Sets CPU governor to performance
- Sets CPU energy performance policy to performance
- Sets CPU max performance to 100%
- Enables CPU boost
- Sets platform profile to performance
- Disables Wi-Fi power saving
- Disables audio power saving
- Sets PCIe power management to default/on

**Requirements:**
- Must be run with sudo
- Battery level must be 15% or higher
- Does not run if already active

**Usage:**
```bash
sudo force-boost
```

### 2. force-boost-off
Disables force boost mode and restores original TLP settings.

**Features:**
- Removes temporary TLP configuration
- Restarts TLP service to apply original settings
- Removes all temporary files and services
- Restores normal power management profiles

**Usage:**
```bash
sudo force-boost-off
```

### 3. force-boost-status
Checks if force boost mode is currently active.

**Features:**
- Shows if boost is active or inactive
- Shows current CPU governor
- Shows battery level if available

**Usage:**
```bash
sudo force-boost-status
# or without sudo for status only
force-boost-status
```

## Important Notes

1. **Battery Life Impact**: Force boost mode will significantly reduce battery life. Use only when necessary.

2. **Battery Threshold**: The script will not activate if battery level is below 15% to preserve battery health.

3. **Persistence**: The boost remains active until:
   - System shutdown/reboot
   - Manual execution of `force-boost-off`
   - The script automatically cleans up temporary files

4. **Safety**: The original TLP configuration is preserved and restored when boost is disabled.

5. **TLP Integration**: Uses TLP's drop-in configuration system (/etc/tlp.d/) for temporary overrides.

## Installation Location
- `/usr/local/bin/force-boost`
- `/usr/local/bin/force-boost-off`
- `/usr/local/bin/force-boost-status`

## Configuration Files
- Temporary configuration: `/etc/tlp.d/99-force-boost.conf`
- Status marker: `/tmp/force_boost_active`
- Original settings backup: `/tmp/tlp_original_settings_*`

## Troubleshooting

If force boost seems stuck:
1. Check status: `sudo force-boost-status`
2. Try disabling: `sudo force-boost-off`
3. If still having issues, manually remove the config: `sudo rm /etc/tlp.d/99-force-boost.conf`
4. Restart TLP: `sudo systemctl restart tlp`