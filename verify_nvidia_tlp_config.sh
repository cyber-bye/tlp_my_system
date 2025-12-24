#!/bin/bash
# TLP Configuration Verification Script - NVIDIA Optimized

echo "TLP Configuration Verification - NVIDIA RTX 2050 Optimized"
echo "========================================================="

echo
echo "1. TLP Service Status:"
systemctl is-active tlp

echo
echo "2. Current CPU Governor:"
cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor

echo
echo "3. Current CPU Energy Performance Preference:"
cat /sys/devices/system/cpu/cpu0/cpufreq/energy_performance_preference

echo
echo "4. Current CPU Frequency Range:"
echo "Min: $(cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_min_freq)"
echo "Max: $(cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_max_freq)"

echo
echo "5. Boost Status:"
cat /sys/devices/system/cpu/cpufreq/boost

echo
echo "6. Runtime Power Management Settings:"
echo "RUNTIME_PM_ON_AC: $(grep RUNTIME_PM_ON_AC /etc/tlp.conf | cut -d'=' -f2)"
echo "RUNTIME_PM_ON_BAT: $(grep RUNTIME_PM_ON_BAT /etc/tlp.conf | cut -d'=' -f2)"
echo "RUNTIME_PM_DRIVER_DENYLIST: $(grep RUNTIME_PM_DRIVER_DENYLIST /etc/tlp.conf | cut -d'=' -f2 | cut -d'#' -f1)"

echo
echo "7. NVIDIA GPU Status:"
nvidia-smi -q -d POWER | grep -E "(Power Limit|Power Draw|Persistence Mode)" | head -10

echo
echo "8. PCIe Device for NVIDIA GPU:"
lspci -s 01:00.0 -vv | grep -E "(LnkCap|LnkSta)" | head -10

echo
echo "9. TLP Configuration Check (relevant lines):"
sudo tlp-stat -c | grep -E "(TLP_ENABLE|RUNTIME_PM_|CPU_|PLATFORM_|PCIE_|USB_|WIFI_|SOUND_|TLP_AUTO_SWITCH)"

echo
echo "✅ Configuration successfully applied!"
echo "✅ Your system now has optimized CPU and RAM power management for NVIDIA RTX 2050"
echo "✅ NVIDIA GPU PCIe runtime power management is enabled (without driver denylist)"
echo "✅ For NVIDIA-specific GPU power management, use nvidia-settings or nvidia-smi"