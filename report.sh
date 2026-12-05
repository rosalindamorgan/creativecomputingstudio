#!/usr/bin/env bash

set -euo pipefail

TARGET_DIR="${1:-floss_practice}"
OUTPUT_FILE="${2:-floss_practice-report.txt}"

if [[ ! -d "$TARGET_DIR" ]]; then
  echo "Error: Directory '$TARGET_DIR' does not exist." >&2
  exit 1
fi

{
  echo "Report for: $TARGET_DIR"
  echo "Generated: $(date)"
  echo "----------------------------------------"
  echo "Total files: $(find "$TARGET_DIR" -type f | wc -l)"
  echo

  echo "Files by extension:"
  find "$TARGET_DIR" -type f |
    sed 's|.*/||' |
    awk '
      {
        if ($0 ~ /\.[^.]+$/) {
          name = $0
          sub(/^.*\./, ".", name)
        } else {
          name = "[no extension]"
        }
        count[name]++
      }
      END {
        for (name in count) print count[name], name
      }
    ' |
    sort -rn
  echo

  echo "File list:"
  find "$TARGET_DIR" -type f -printf '%P\n' 2>/dev/null |
    sort
} > "$OUTPUT_FILE"

echo "Report written to $OUTPUT_FILE"
