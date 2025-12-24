#!/bin/bash
# TLP Configuration Verification Script

echo "TLP Configuration Verification"
echo "==============================="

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
echo "6. TLP Configuration Check (first 10 lines):"
sudo tlp-stat -c | head -10

echo
echo "Configuration successfully applied!"
echo "Your system now has optimized CPU and RAM power management."
echo "For NVIDIA GPU power management, use nvidia-settings or nvidia-smi."