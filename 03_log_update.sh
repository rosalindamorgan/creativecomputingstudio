#!/bin/bash

LOG_FILE="README.md"
TIMESTAMP=$(date)

read -p "Enter your project update: " LOG_ENTRY

echo "## Update - $TIMESTAMP" >> "$LOG_FILE"
echo "$LOG_ENTRY" >> "$LOG_FILE"
echo "" >> "$LOG_FILE"

git add "$LOG_FILE"
git commit -m "Updated project log"
