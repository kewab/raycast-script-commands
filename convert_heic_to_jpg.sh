#!/bin/bash

# Raycast metadata
# Converts all HEIC images in a specified directory to JPG using sips

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Convert HEIC to JPG
# @raycast.mode compact

# Optional parameters:
# @raycast.icon 🖼


# Documentation:
# @raycast.author deacyn
# @raycast.authorURL https://raycast.com/deacyn

DIR=$(osascript -e 'tell application "Finder" 
    if (count of (get selection)) is greater than 0 then
        set theSelected to item 1 of (get selection)
        if (class of theSelected) is folder then
            set thePath to POSIX path of (theSelected as alias)
        else
            set thePath to POSIX path of (container of theSelected as alias)
        end if
    else
        set thePath to POSIX path of (path to desktop)
    end if
end tell
return thePath')

# Check if the directory exists
if [[ ! -d "$DIR" ]]; then
    echo "Directory does not exist"
    exit 1
fi

# Find all .heic files and convert to .jpg
find "$DIR" -name "*.heic" -type f | while read -r file; do
    # Get the file name without extension
    filename="${file%.*}"

    # Convert the .heic to .jpg using sips
    echo "Converting $file to $filename.jpg"
    sips -s format jpeg "$file" --out "$filename.jpg"

    # Check if conversion was successful
    if [ $? -eq 0 ]; then
        echo "Successfully converted $file to $filename.jpg"
    else
        echo "Failed to convert $file"
    fi
done

echo "Conversion completed!"
