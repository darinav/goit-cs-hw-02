#!/bin/bash
# [Task 1] A simple URL checker script
# Usage: chmod +x url-checker.bash && ./url-checker.bash

SITES=(
    "https://www.google.com"
    "https://www.github.com"
    "https://nonexistent.example.com"
)

LOG_FILE="url_status.log"
> "$LOG_FILE"

echo "Start checking urls..."

for site in "${SITES[@]}"; do

    http_code=$(curl -L -s -o /dev/null -w "%{http_code}" --connect-timeout 5 "$site")

    if [ "$http_code" -eq 200 ]; then
        echo "$site is UP" >> "$LOG_FILE"
    else
        echo "$site is DOWN" >> "$LOG_FILE"
    fi
done

echo "Check ended. Log: $LOG_FILE"
echo " >>> Start of log: "
cat "$LOG_FILE"
echo " >>> End of log. "


