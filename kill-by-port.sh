#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Kill Process by Port
# @raycast.mode compact

# Optional parameters:
# @raycast.icon 💀
# @raycast.argument1 { "type": "text", "placeholder": "Port Number" }

# Documentation:
# @raycast.description Kill the process occupying the given port
# @raycast.author Ming Ping
# @raycast.authorURL https://your-website.com

PORT="$1"

if [[ -z "$PORT" ]]; then
  echo "请输入端口号"
  exit 1
fi

PID=$(lsof -t -i :$PORT)

if [[ -z "$PID" ]]; then
  echo "端口 $PORT 没有找到相关进程"
  exit 0
fi

kill -9 $PID
if [[ $? -eq 0 ]]; then
  echo "已结束占用端口 $PORT 的进程 (PID: $PID)"
else
  echo "结束进程失败，请检查权限"
fi
