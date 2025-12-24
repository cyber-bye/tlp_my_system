#!/bin/bash
# force-boost-off - Disable force boost mode and restore TLP settings
# Usage: sudo force-boost-off

# Check if running as root
if [[ $EUID -ne 0 ]]; then
   echo "This script must be run as root (use sudo)" 
   exit 1
fi

# Check if force boost is active
FORCE_BOOST_FILE="/tmp/force_boost_active"

if [ ! -f "$FORCE_BOOST_FILE" ]; then
    echo "Force boost is not currently active."
    exit 1
fi

echo "Disabling force boost mode..."

# Remove the temporary TLP configuration
DROP_IN_DIR="/etc/tlp.d"
FORCE_BOOST_CONFIG="$DROP_IN_DIR/99-force-boost.conf"

if [ -f "$FORCE_BOOST_CONFIG" ]; then
    rm "$FORCE_BOOST_CONFIG"
    echo "Removed temporary boost configuration."
else
    # Try alternative location
    DROP_IN_DIR="/etc/default/tlp.d"
    FORCE_BOOST_CONFIG="$DROP_IN_DIR/99-force-boost.conf"
    if [ -f "$FORCE_BOOST_CONFIG" ]; then
        rm "$FORCE_BOOST_CONFIG"
        echo "Removed temporary boost configuration."
    fi
fi

# Restart TLP to apply original settings
systemctl restart tlp

# Apply original CPU governor if we can find a balanced setting
for cpu in /sys/devices/system/cpu/cpu[0-9]*; do
    if [ -f "$cpu/cpufreq/scaling_governor" ]; then
        # Try to set to a balanced governor (powersave if available, otherwise performance)
        if grep -q "powersave" "$cpu/cpufreq/scaling_available_governors" 2>/dev/null; then
            echo "powersave" > "$cpu/cpufreq/scaling_governor" 2>/dev/null || true
        fi
    fi
done

# Remove the active marker file
rm "$FORCE_BOOST_FILE"

# Disable and remove the systemd service
systemctl disable --now force-boost.service 2>/dev/null || true
rm -f /etc/systemd/system/force-boost.service

# Clean up temporary files
rm -f /tmp/tlp_force_boost.conf

echo "Force boost mode has been disabled."
echo "TLP settings have been restored to their original configuration."
echo "System is now using normal power management profiles."