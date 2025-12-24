#!/bin/bash
# force-boost - Temporary performance boost script for battery mode
# This script temporarily overrides TLP settings for maximum performance on battery
# Usage: sudo force-boost
# The boost remains active until system shutdown or force-boost-off is called

# Check if running as root
if [[ $EUID -ne 0 ]]; then
   echo "This script must be run as root (use sudo)" 
   exit 1
fi

# Check battery level
BATTERY_PERCENT=$(cat /sys/class/power_supply/BAT*/capacity 2>/dev/null | head -1)

if [ -z "$BATTERY_PERCENT" ]; then
    echo "Cannot determine battery level. Assuming AC power or no battery."
    echo "This script is intended for battery use only."
    exit 1
fi

if [ "$BATTERY_PERCENT" -lt 15 ]; then
    echo "Battery level is ${BATTERY_PERCENT}%. Script will not run below 15% to preserve battery life."
    exit 1
fi

echo "Battery level: ${BATTERY_PERCENT}%"
echo "Activating force boost mode..."

# Create temporary override file
FORCE_BOOST_FILE="/tmp/force_boost_active"

# Check if already active
if [ -f "$FORCE_BOOST_FILE" ]; then
    echo "Force boost is already active. Use 'force-boost-off' to disable."
    exit 1
fi

# Store original values before changing
echo "Storing original TLP settings..."

# Create backup of current TLP settings
ORIGINAL_SETTINGS="/tmp/tlp_original_settings_$(date +%s)"
cat > "$ORIGINAL_SETTINGS" << EOF
# Original TLP settings backup
CPU_SCALING_GOVERNOR_ON_BAT=$(grep "CPU_SCALING_GOVERNOR_ON_BAT" /etc/tlp.conf | cut -d'=' -f2 | sed 's/"//g')
CPU_ENERGY_PERF_POLICY_ON_BAT=$(grep "CPU_ENERGY_PERF_POLICY_ON_BAT" /etc/tlp.conf | cut -d'=' -f2 | sed 's/"//g')
CPU_MAX_PERF_ON_BAT=$(grep "CPU_MAX_PERF_ON_BAT" /etc/tlp.conf | cut -d'=' -f2 | sed 's/"//g')
CPU_BOOST_ON_BAT=$(grep "CPU_BOOST_ON_BAT" /etc/tlp.conf | cut -d'=' -f2 | sed 's/"//g')
PLATFORM_PROFILE_ON_BAT=$(grep "PLATFORM_PROFILE_ON_BAT" /etc/tlp.conf | cut -d'=' -f2 | sed 's/"//g')
WIFI_PWR_ON_BAT=$(grep "WIFI_PWR_ON_BAT" /etc/tlp.conf | cut -d'=' -f2 | sed 's/"//g')
SOUND_POWER_SAVE_ON_BAT=$(grep "SOUND_POWER_SAVE_ON_BAT" /etc/tlp.conf | cut -d'=' -f2 | sed 's/"//g')
PCIE_ASPM_ON_BAT=$(grep "PCIE_ASPM_ON_BAT" /etc/tlp.conf | cut -d'=' -f2 | sed 's/"//g')
RUNTIME_PM_ON_BAT=$(grep "RUNTIME_PM_ON_BAT" /etc/tlp.conf | cut -d'=' -f2 | sed 's/"//g')
EOF

# Apply performance-optimized settings temporarily
echo "Applying performance boost settings..."

# Create temporary TLP config with performance settings
TEMP_TLP_CONFIG="/tmp/tlp_force_boost.conf"
cat > "$TEMP_TLP_CONFIG" << EOF
# Temporary force boost configuration
CPU_SCALING_GOVERNOR_ON_BAT=performance
CPU_ENERGY_PERF_POLICY_ON_BAT=performance
CPU_MAX_PERF_ON_BAT=100
CPU_BOOST_ON_BAT=1
PLATFORM_PROFILE_ON_BAT=performance
WIFI_PWR_ON_BAT=off
SOUND_POWER_SAVE_ON_BAT=0
PCIE_ASPM_ON_BAT=default
RUNTIME_PM_ON_BAT=on
EOF

# Apply the temporary settings by overriding current TLP configuration
# We'll use a temporary drop-in configuration file
DROP_IN_DIR="/etc/tlp.d"
if [ ! -d "$DROP_IN_DIR" ]; then
    DROP_IN_DIR="/etc/default/tlp.d"  # Alternative location
    if [ ! -d "$DROP_IN_DIR" ]; then
        # Create the directory if it doesn't exist
        mkdir -p /etc/tlp.d
        DROP_IN_DIR="/etc/tlp.d"
    fi
fi

FORCE_BOOST_CONFIG="$DROP_IN_DIR/99-force-boost.conf"
cp "$TEMP_TLP_CONFIG" "$FORCE_BOOST_CONFIG"

# Restart TLP to apply changes
systemctl restart tlp

# Apply immediate CPU governor change for immediate effect
for cpu in /sys/devices/system/cpu/cpu[0-9]*; do
    if [ -f "$cpu/cpufreq/scaling_governor" ]; then
        echo "performance" > "$cpu/cpufreq/scaling_governor" 2>/dev/null || true
    fi
done

# Apply immediate EPP change if available
for cpu in /sys/devices/system/cpu/cpu[0-9]*; do
    if [ -f "$cpu/cpufreq/energy_performance_preference" ]; then
        echo "performance" > "$cpu/cpufreq/energy_performance_preference" 2>/dev/null || true
    fi
done

# Create the active marker file
touch "$FORCE_BOOST_FILE"

# Create a systemd service to ensure boost remains active across reboots until manually disabled
SYSTEMD_SERVICE="/etc/systemd/system/force-boost.service"
cat > "$SYSTEMD_SERVICE" << EOF
[Unit]
Description=Force Boost Service
After=multi-user.target
Wants=multi-user.target

[Service]
Type=oneshot
ExecStart=/bin/true
RemainAfterExit=yes
ExecReload=/bin/true

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable --now force-boost.service 2>/dev/null || true

echo "Force boost mode activated!"
echo "All components are now set to maximum performance:"
echo "- CPU governor: performance"
echo "- CPU energy policy: performance" 
echo "- CPU max performance: 100%"
echo "- CPU boost: enabled"
echo "- Platform profile: performance"
echo "- Wi-Fi power saving: disabled"
echo "- Audio power saving: disabled"
echo "- PCIe power management: default/on"
echo
echo "Battery level: ${BATTERY_PERCENT}%"
echo "This boost will remain active until shutdown or force-boost-off is called."
echo
echo "Note: This will significantly reduce battery life. Use only when necessary."