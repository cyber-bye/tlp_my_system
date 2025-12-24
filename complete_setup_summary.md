# Complete TLP Power Management Setup with Force Boost Scripts

## Overview
This system now has a complete power management solution with TLP optimized for your dual GPU system (AMD integrated + NVIDIA RTX 2050) and includes custom force boost scripts for temporary performance enhancement.

## Main TLP Configuration
- **System**: HP Victus Gaming Laptop with AMD Ryzen 5 7535HS + NVIDIA RTX 2050
- **CPU**: Optimized power management with automatic AC/Battery switching
- **RAM**: Memory sleep optimized for power saving
- **GPUs**: Both integrated AMD and dedicated NVIDIA GPUs properly managed
- **NVIDIA Support**: PRIME-compatible configuration (driver not denylisted)

## Force Boost Scripts Installation

### 1. force-boost
- **Purpose**: Temporarily boost performance on battery (except <15% battery)
- **Features**: Sets all components to maximum performance
- **Usage**: `sudo force-boost`
- **Persistence**: Remains active until shutdown or force-boost-off

### 2. force-boost-off
- **Purpose**: Disable force boost and restore original settings
- **Features**: Removes temporary configuration and restarts TLP
- **Usage**: `sudo force-boost-off`

### 3. force-boost-status
- **Purpose**: Check if force boost is currently active
- **Features**: Shows current status and CPU governor
- **Usage**: `sudo force-boost-status` or `force-boost-status`

## Safety Features
- Battery threshold check (won't activate below 15%)
- Original TLP settings preserved and restored
- System stability maintained
- No boot issues or conflicts with existing configuration

## Files Created
1. `/etc/tlp.conf` - Optimized TLP configuration for dual GPU system
2. `/usr/local/bin/force-boost` - Performance boost script
3. `/usr/local/bin/force-boost-off` - Disable boost script
4. `/usr/local/bin/force-boost-status` - Check status script
5. `/etc/tlp.conf.backup.original` - Original TLP config backup
6. `/etc/tlp.conf.backup.safe` - Safe TLP config backup
7. Various documentation files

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

## Verification
All scripts have been tested and are working properly. The system maintains stability while providing the requested temporary performance boost capability when needed on battery power.