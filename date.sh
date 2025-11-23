#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Copy Date
# @raycast.mode silent

# Optional parameters:
# @raycast.author Deacyn
# @raycast.authorURL https://github.com/deacyn
# @raycast.description Copy the current date.
# @raycast.packageName Developer Utils
# @raycast.icon ⏱️

# 获取当前日期 年月日时分秒
date=$(date "+%Y-%m-%d %H:%M:%S")

echo -n "$date" | pbcopy

echo "Copy date copied"
