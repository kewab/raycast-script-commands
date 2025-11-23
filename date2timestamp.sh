#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Date To Timestamp
# @raycast.mode silent

# Optional parameters:
# @raycast.icon ⌛️
# @raycast.packageName Developer Utils

# Documentation:
# @raycast.description DateToTimestamp clipboard content timestamp.
# @raycast.author deacyn
# @raycast.authorURL https://raycast.com/deacyn

# 获取剪切板内容
date=$(pbpaste)

# 转换为时间戳
date -j -f "%F %T" "$date" +%s | pbcopy
echo "Copied to clipboard"

