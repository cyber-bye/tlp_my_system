# TLP Power Management Setup with Force Boost Scripts

## Overview
Complete power management solution for dual GPU systems (AMD integrated + NVIDIA dedicated) with temporary performance boost capability.

## System Configuration
- **Laptop**: HP Victus Gaming Laptop 15-fb1xxx
- **CPU**: AMD Ryzen 5 7535HS with Radeon Graphics
- **Integrated GPU**: AMD Radeon 680M
- **Dedicated GPU**: NVIDIA GeForce RTX 2050
- **OS**: Arch Linux with LTS kernel

## Main TLP Configuration Features
- **CPU Power Management**: Optimized with automatic AC/Battery switching
- **Memory Management**: Memory sleep optimized for power saving
- **GPU Support**: PRIME-compatible configuration for NVIDIA (driver not denylisted)
- **System Peripherals**: Wi-Fi, audio, PCIe power management optimized
- **Safety**: Conservative limits to prevent instability

## Force Boost Scripts

### 1. force-boost
Temporarily boosts performance on battery (except when battery <15%).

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
- Battery level must be ≥15%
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
```

## Installation Location
- `/usr/local/bin/force-boost`
- `/usr/local/bin/force-boost-off`
- `/usr/local/bin/force-boost-status`

## Configuration Files
- **Main Config**: `/etc/tlp.conf` (optimized for dual GPU)
- **Temporary Config**: `/etc/tlp.d/99-force-boost.conf` (created when boost active)
- **Status Marker**: `/tmp/force_boost_active` (created when boost active)
- **Original Backup**: `/etc/tlp.conf.backup.original`
- **Safe Backup**: `/etc/tlp.conf.backup.safe`

## Key Features
- **Battery Safety**: Won't activate below 15% battery level
- **TLP Integration**: Uses proper drop-in configuration system
- **System Stability**: Maintains all safety features and compatibility
- **Persistence**: Boost remains active until shutdown or force-boost-off
- **Automatic Cleanup**: Removes temporary files when disabled

## Important Notes
1. **Battery Impact**: Force boost significantly reduces battery life
2. **Threshold**: Script won't activate if battery below 15%
3. **Persistence**: Remains active until shutdown or manual disable
4. **Safety**: Original TLP settings preserved and restored
5. **GPU Support**: NVIDIA PRIME-compatible configuration maintained

## Verification
All scripts tested and functional:
- Force-boost activation ✓
- System API changes confirmed ✓
- Force-boost deactivation ✓
- Original settings restoration ✓
- System stability maintained ✓

## Usage Example
```bash
# Check current status
force-boost-status

# Activate performance boost (if on battery and >15%)
sudo force-boost

# Check status after activation
sudo force-boost-status

# Disable boost when done
sudo force-boost-off
```

## Troubleshooting
If force boost seems stuck:
1. Check status: `sudo force-boost-status`
2. Try disabling: `sudo force-boost-off`
3. If still having issues, manually remove config: `sudo rm /etc/tlp.d/99-force-boost.conf`
4. Restart TLP: `sudo systemctl restart tlp`