#!/bin/bash

TARGET_DIR="${1:-.}"
REPORT_FILE="audit_report.txt"

# Verify directory existence
if [ ! -d "$TARGET_DIR" ]; then
    echo "Error: Directory $TARGET_DIR does not exist."
    exit 1
fi

FILE_COUNT=0
DIR_COUNT=0
EXEC_COUNT=0

# Iterate through items
for ITEM in "$TARGET_DIR"/*; do
    if [ -d "$ITEM" ]; then
        DIR_COUNT=$((DIR_COUNT + 1))
    elif [ -f "$ITEM" ]; then
        FILE_COUNT=$((FILE_COUNT + 1))
        if [ -x "$ITEM" ]; then
            EXEC_COUNT=$((EXEC_COUNT + 1))
        fi
    fi
done

# Output generation
REPORT="Audit Report for $TARGET_DIR
----------------------------
Directories: $DIR_COUNT
Regular Files: $FILE_COUNT
Executable Files: $EXEC_COUNT"

echo "$REPORT"
echo "$REPORT" > "$REPORT_FILE"
