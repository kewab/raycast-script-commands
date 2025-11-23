#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Timestamp To Date
# @raycast.mode silent

# Optional parameters:
# @raycast.icon ⌛️
# @raycast.packageName Developer Utils

# Documentation:
# @raycast.description TimestampToDate clipboard content date.
# @raycast.author deacyn
# @raycast.authorURL https://raycast.com/deacyn
timestamp=$(pbpaste)
pbpaste | date -j -f '%s' "$timestamp" '+%F %T' | pbcopy
echo "Copied to clipboard"

