#!/bin/bash
# Usage: ./userinfo.sh <username>

# Check if argument was provided
if [ -z "$1" ]; then
    echo "Error: No username provided."
    echo "Usage: $0 <username>"
    exit 1
fi

# Check if user exists on the system
if id "$1" &> /dev/null; then
    echo "User: $1"
    echo "UID: $(id -u "$1")"
    echo "Home directory: $(getent passwd "$1" | cut -d: -f6)"
    exit 0
else
    echo "User '$1' not found."
    exit 2
fi
