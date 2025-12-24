# TLP Power Management with Force Boost Scripts

## Overview

Complete power management solution for dual GPU systems (AMD integrated + NVIDIA dedicated) with temporary performance boost capability. This setup optimizes power management for laptops with both integrated and dedicated GPUs while providing temporary performance boost when needed.

## Features

- **Optimized TLP configuration** for dual GPU systems (AMD + NVIDIA)
- **Automatic power profile switching** between AC and battery
- **PRIME-compatible NVIDIA support** (driver not denylisted)
- **Temporary performance boost** via `force-boost` script
- **Battery safety threshold** (won't boost below 15%)
- **Complete configuration restoration** when boost disabled

## Installation

### Prerequisites
- Linux system with TLP installed
- NVIDIA proprietary drivers (if using NVIDIA GPU)
- Administrative privileges (sudo access)

### Installation Steps

1. **Clone or download the repository:**
   ```bash
   git clone <repository-url>
   cd tlp-power-management
   ```

2. **Install the scripts:**
   ```bash
   sudo cp force-boost.sh /usr/local/bin/force-boost
   sudo cp force-boost-off.sh /usr/local/bin/force-boost-off
   sudo cp force-boost-status.sh /usr/local/bin/force-boost-status
   sudo chmod +x /usr/local/bin/force-boost*
   ```

3. **Backup your current TLP configuration:**
   ```bash
   sudo cp /etc/tlp.conf /etc/tlp.conf.backup.original
   ```

4. **Apply the optimized configuration:**
   ```bash
   sudo cp tlp.conf /etc/tlp.conf
   ```

5. **Restart TLP service:**
   ```bash
   sudo systemctl restart tlp
   ```

## Usage

### Basic Commands

- **Check current status:**
  ```bash
  force-boost-status
  ```

- **Activate performance boost (on battery, >15%):**
  ```bash
  sudo force-boost
  ```

- **Disable performance boost:**
  ```bash
  sudo force-boost-off
  ```

### Configuration

The main configuration file `/etc/tlp.conf` includes optimized settings for:
- CPU power management with automatic AC/Battery switching
- Memory sleep optimization
- GPU power management (PRIME-compatible for NVIDIA)
- System peripheral power management

## Scripts Description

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

### 2. force-boost-off
Disables force boost mode and restores original TLP settings.

### 3. force-boost-status
Checks if force boost mode is currently active.

## Safety Features

- **Battery Safety**: Won't activate below 15% battery level
- **TLP Integration**: Uses proper drop-in configuration system
- **System Stability**: Maintains all safety features and compatibility
- **Persistence**: Boost remains active until shutdown or force-boost-off
- **Automatic Cleanup**: Removes temporary files when disabled

## Troubleshooting

If force boost seems stuck:
1. Check status: `sudo force-boost-status`
2. Try disabling: `sudo force-boost-off`
3. If still having issues, manually remove config: `sudo rm /etc/tlp.d/99-force-boost.conf`
4. Restart TLP: `sudo systemctl restart tlp`

## System Compatibility

- Tested on HP Victus Gaming Laptop with AMD Ryzen 5 7535HS + NVIDIA RTX 2050
- Should work on other dual GPU systems with appropriate adjustments
- Compatible with Arch Linux, but should work on other distributions with TLP

## License

MIT License - See LICENSE file for details.

## Author

Vikas