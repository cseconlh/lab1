#!/bin/bash

# check for readable file
if [ $# -ne 1 ] || [ ! -r "$1" ]; then
	echo "Error: unable to access file." >&2
	exit 1
fi

file="$1"
echo "| Area | Doses administered |"
echo "| :-------- | --------: |"
grep ",All," "$file" | cut -d',' -f2,10 | sort -t',' -k2 -nr | head -n 10 | sed 's/^/|/' | sed 's/$/|/' | tr ',' '|'
