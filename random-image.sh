#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Random Image
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 🖼
# @raycast.argument1 { "type": "text", "placeholder": "Width" }
# @raycast.argument2 { "type": "text", "placeholder": "Height" }

# Documentation:
# @raycast.author deacyn
# @raycast.authorURL https://raycast.com/deacyn

cd ~/Downloads/ && curl -JLO --connect-time 3 --max-time 8 --url https://picsum.photos/"$1"/"$2"

echo "下载成功!"

retry_count=3
retry_delay=5
downloaded=false

url="https://picsum.photos/$1/$2"

for ((i=1; i<=retry_count; i++))
do
  cd ~/Downloads/ && curl -JLO --connect-time 3 --max-time 8 --url "$url" && downloaded=true

  if [ $downloaded = true ]; then
    echo -n "$url" | pbcopy
    echo "下载成功！"
    break
  else
    sleep $retry_delay
  fi
done

if [ $downloaded = false ]; then
  echo "下载失败！"
fi
