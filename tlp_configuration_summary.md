# Comprehensive TLP Power Management Configuration Summary - NVIDIA RTX 2050 Optimized

## System Configuration Overview

This configuration optimizes CPU, RAM, integrated GPU (AMD), and dedicated GPU (NVIDIA RTX 2050) power management while ensuring system stability. The system is an HP Victus laptop with AMD Ryzen 5 7535HS (with integrated Radeon 680M) and NVIDIA GeForce RTX 2050.

### CPU Power Management
- **AC Power**: Performance governor, full performance (100% max P-state), boost enabled
- **Battery Power**: Powersave governor, limited to 80% max P-state, boost disabled
- **Power Saver Mode**: Powersave governor, limited to 60% max P-state, boost disabled

### Memory & Platform Management
- **Memory Sleep**: s2idle on AC, deep on battery for optimal power saving
- **Platform Profile**: Performance on AC, balanced on battery, low-power in saver mode

### System Bus & Peripherals
- **PCIe Power Management**: Enabled on battery for additional power savings
- **Runtime PM**: On for AC, auto for battery to save power on idle devices
- **NVIDIA GPU Support**: Runtime PM enabled without driver denylist (for PRIME support)
- **USB Autosuspend**: Enabled to save power on idle USB devices
- **Wi-Fi Power Management**: Off on AC, on for battery to save power
- **Audio Power Management**: Enabled on both AC and battery

## GPU-Specific Configuration

### Integrated GPU (AMD Radeon 680M)
- **Driver**: amdgpu
- **Power Control**: Managed by amdgpu driver
- **TLP Integration**: PCIe power management through runtime PM

### Dedicated GPU (NVIDIA RTX 2050)
- **Driver**: nvidia (proprietary)
- **Hardware Limit**: 45W TDP (as per manufacturer specification)
- **Current Power Draw**: ~2.2W (when idle)
- **Max Power Limit**: 50W (as per nvidia-smi)
- **TLP Integration**: PCIe power management through runtime PM
- **NVIDIA-Specific TLP Settings**:
  - `RUNTIME_PM_DRIVER_DENYLIST="mei_me nouveau radeon xhci_hcd"` (NVIDIA driver NOT in denylist)
  - This allows both TLP PCIe power management and NVIDIA PRIME to function properly

### Important Notes:
- The RTX 2050 45W has a **hardware power limit** of 45W set by the manufacturer
- TLP can only manage GPU power at the **PCIe bus level**, not internal GPU power states
- NVIDIA GPU power management is primarily handled by the NVIDIA driver itself
- The configuration **does NOT denylist** the NVIDIA driver for PRIME support

### For Direct NVIDIA GPU Power Management:
- Use `nvidia-settings` for manual configuration
- Use `nvidia-smi` for monitoring GPU power usage
- Note: Power limit commands (`nvidia-smi -pl`) may not work on mobile GPUs like RTX 2050

## Complete TLP Settings Applied

### CPU Settings
- CPU_SCALING_GOVERNOR_ON_AC=performance
- CPU_SCALING_GOVERNOR_ON_BAT=powersave
- CPU_ENERGY_PERF_POLICY_ON_AC=balance_performance
- CPU_ENERGY_PERF_POLICY_ON_BAT=balance_power
- CPU_MIN_PERF_ON_AC=0, CPU_MAX_PERF_ON_AC=100
- CPU_MIN_PERF_ON_BAT=0, CPU_MAX_PERF_ON_BAT=80
- CPU_BOOST_ON_AC=1, CPU_BOOST_ON_BAT=0

### System Power Management
- PLATFORM_PROFILE_ON_AC=performance
- PLATFORM_PROFILE_ON_BAT=balanced
- MEM_SLEEP_ON_AC=s2idle, MEM_SLEEP_ON_BAT=deep
- PCIE_ASPM_ON_AC=default, PCIE_ASPM_ON_BAT=powersave
- RUNTIME_PM_ON_AC=on, RUNTIME_PM_ON_BAT=auto

### Peripherals
- USB_AUTOSUSPEND=1
- WIFI_PWR_ON_AC=off, WIFI_PWR_ON_BAT=on
- SOUND_POWER_SAVE_ON_AC=1, SOUND_POWER_SAVE_ON_BAT=1

## Verification Commands

To check your system's power management:

```bash
# Check current TLP settings
sudo tlp-stat -c

# Check CPU frequency scaling
sudo tlp-stat -p

# Check system power status
sudo tlp-stat -s

# Check disk and storage settings
sudo tlp-stat -d

# Check battery status (if applicable)
sudo tlp-stat -b

# Check USB power management
sudo tlp-stat -u

# Check NVIDIA GPU status
nvidia-smi
nvidia-smi -q -d POWER

# Check PCIe power management for GPUs
cat /sys/bus/pci/devices/0000:06:00.0/power/control  # AMD GPU
cat /sys/bus/pci/devices/0000:01:00.0/power/control  # NVIDIA GPU
```

## Power Profile Switching

You can manually switch between power profiles:
- `sudo tlp ac` - Switch to AC/performance mode
- `sudo tlp bat` - Switch to balanced/battery mode
- `sudo tlp power-saver` - Switch to power saver mode

## Safety Features

- Conservative CPU frequency limits to prevent instability
- Automatic switching between AC and battery modes
- Safe PCIe power management settings that work with NVIDIA GPUs
- Preserved system defaults where not explicitly configured
- NVIDIA driver NOT denylisted to maintain PRIME functionality
- Properly configured for dual GPU system (AMD integrated + NVIDIA dedicated)

## Troubleshooting

If you encounter any issues:
1. Restore the original configuration: `sudo cp /etc/tlp.conf.backup.safe /etc/tlp.conf`
2. Restart TLP: `sudo systemctl restart tlp`
3. For NVIDIA-specific issues, check with: `nvidia-smi`
4. For AMD GPU issues, check with: `sudo tlp-stat -p`
5. Report issues to check if settings need adjustment

## System Reboot

After applying these changes, a reboot is not required but is recommended to ensure all settings are properly applied.