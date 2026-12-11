#!/bin/bash

echo "===== WIFI PASSWORD VIEWER ====="

echo "Saved WiFi Networks:"

nmcli -t -f NAME,TYPE connection show | while IFS=: read -r name type
do
    if [ "$type" = "802-11-wireless" ]
    then
        echo ""
        echo "WiFi Name: $name"

        password=$(sudo nmcli --show-secrets \
        -g 802-11-wireless-security.psk \
        connection show "$name" 2>/dev/null)

        if [ -n "$password" ]
        then
            echo "Password: $password"
        else
            echo "Password: Not available"
        fi
    fi
done
