#!/bin/sh

# Check that both arguments are provided
if [ "$#" -ne 2 ]; then
    echo "Error: Both writefile and writestr must be specified."
    exit 1
fi

writefile="$1"
writestr="$2"

# Create the directory path if it does not exist
dirpath=$(dirname "$writefile")
if ! mkdir -p "$dirpath"; then
    echo "Error: Could not create directory path for $writefile."
    exit 1
fi

# Write the string to the file (overwrite if it exists)
if ! printf "%s" "$writestr" > "$writefile"; then
    echo "Error: Could not create or write to file $writefile."
    exit 1
fi

exit 0

