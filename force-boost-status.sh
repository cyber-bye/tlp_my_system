#!/bin/bash
# force-boost-status - Check if force boost mode is active
# Usage: sudo force-boost-status (or without sudo if checking status only)

FORCE_BOOST_FILE="/tmp/force_boost_active"

if [ -f "$FORCE_BOOST_FILE" ]; then
    echo "Force boost mode: ACTIVE"
    
    # Show current CPU governor to confirm boost is active
    CURRENT_GOVERNOR=$(cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor 2>/dev/null)
    echo "Current CPU governor: $CURRENT_GOVERNOR"
    
    if [ "$CURRENT_GOVERNOR" = "performance" ]; then
        echo "Performance boost confirmed active"
    else
        echo "Warning: Force boost file exists but governor is not performance"
    fi
    
    # Show battery level
    BATTERY_PERCENT=$(cat /sys/class/power_supply/BAT*/capacity 2>/dev/null | head -1)
    if [ -n "$BATTERY_PERCENT" ]; then
        echo "Battery level: ${BATTERY_PERCENT}%"
    fi
else
    echo "Force boost mode: INACTIVE"
    
    # Show current CPU governor
    CURRENT_GOVERNOR=$(cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor 2>/dev/null)
    echo "Current CPU governor: $CURRENT_GOVERNOR"
    
    # Show battery level
    BATTERY_PERCENT=$(cat /sys/class/power_supply/BAT*/capacity 2>/dev/null | head -1)
    if [ -n "$BATTERY_PERCENT" ]; then
        echo "Battery level: ${BATTERY_PERCENT}%"
    fi
fi