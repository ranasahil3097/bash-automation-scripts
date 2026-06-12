#!/bin/bash
# Server Health Monitor
# Reads sites.txt, checks each site, logs UP/DOWN with status code

# File paths
SITES_FILE="$1"
LOG_FILE="health.log"

if [ -z "$1" ]; then
    echo "Error: No file provided."
    echo "Usage: $0 <sites-file>"
    exit 1
fi

if [ ! -f "$SITES_FILE" ]; then
    echo "Error: File '$SITES_FILE' does not exist."
    exit 2
fi

# Fresh log file each run, with a timestamp header
echo "=== Health Check started at $(date) ===" > "$LOG_FILE"

# Counters
UP=0
DOWN=0

# Loop through each site in the file
while read -r site; do
    # Skip empty lines
    [ -z "$site" ] && continue

    # Hit the site with curl, capture only the HTTP status code
    # --max-time 5 prevents hanging on dead sites
    STATUS=$(curl -o /dev/null -s -w "%{http_code}" --max-time 5 "https://$site")

    # 2xx and 3xx codes = considered UP
    if [[ "$STATUS" =~ ^[23] ]]; then
        echo "[UP]   $site -> $STATUS" >> "$LOG_FILE"
        UP=$((UP + 1))
    else
        echo "[DOWN] $site -> $STATUS" >> "$LOG_FILE"
        DOWN=$((DOWN + 1))
    fi
done < "$SITES_FILE"

# Summary
echo "" >> "$LOG_FILE"
echo "=== Summary: $UP up, $DOWN down ===" >> "$LOG_FILE"

# Print the full log to screen
cat "$LOG_FILE"
