#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Encode URL
# @raycast.mode silent
# @raycast.packageName Developer Utilities

# Optional parameters:
# @raycast.icon 💻

# Documentation:
# @raycast.description Encodes clipboard content url and copies it again.

input=$(pbpaste)

encoded=$(python3 - <<EOF
import urllib.parse
input_text = """$input"""
print(urllib.parse.quote(input_text))
EOF
)

echo -n "$encoded" | pbcopy
echo "Encoded URL"