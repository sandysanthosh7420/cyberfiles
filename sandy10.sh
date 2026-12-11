#!/bin/bash

echo "===== SIMPLE REMINDER ====="

read -p "What should I remind you? " message

read -p "After how many seconds? " seconds

if [[ "$seconds" =~ ^[0-9]+$ ]]
then
    echo "Reminder set successfully!"

    sleep "$seconds"

    echo ""
    echo "===== YOUR REMINDER ====="
    echo "$message"
else
    echo "Please enter a valid number of seconds!"
fi
