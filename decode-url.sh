#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Decode URL
# @raycast.mode silent
# @raycast.packageName Developer Utilities

# Optional parameters:
# @raycast.icon 💻

# Documentation:
# @raycast.description Decodes clipboard content url and copies it again.

input=$(pbpaste)

decoded=$(python3 - <<EOF
import urllib.parse
input_text = """$input"""
try:
    print(urllib.parse.unquote(input_text))
except:
    print(input_text)
EOF
)

echo -n "$decoded" | pbcopy
echo "Decoded URL"