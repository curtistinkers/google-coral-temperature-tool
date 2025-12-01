#!/usr/bin/env sh

# Script to read the temperature from a Coral Edge TPU and print it to the console.

OPT_APEX=$1

APEX_DEVICE=${OPT_APEX:-"apex_0"}

if [ ! -d "/sys/class/apex/$APEX_DEVICE" ]; then
    echo "Error: Coral Edge TPU device '$APEX_DEVICE' not found."
    exit 1
fi

APEX_TEMP_MILLI_CELSIUS=$(cat /sys/class/apex/$APEX_DEVICE/temp)

printf "Coral $APEX_DEVICE TPU temperature: %.2f °C\n" "$(echo "scale=2; $APEX_TEMP_MILLI_CELSIUS / 1000" | bc -l)"

exit 0
