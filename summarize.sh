#!/bin/bash

# summarize.sh
# Lila Hwang
# 9 April 2026
# prints a Markdown summary of given files
# files must be readable and nonzero

# exit if no arguments
if [ $# -eq 0 ]; then
	exit 0
fi

for file in "$@"
do
	if [ ! -r "$file" ]; then
		echo "Error: unable to access file." >&2
		continue
	fi
	case "$file" in
		*.sh) lang="bash" ;;
		*.c|*.h) lang="c" ;;
		*) continue ;;
	esac

	echo "## $(basename "$file")"
	echo "\'\'\'$lang"

	sed '1{/^#!/d}' "$file" | sed '/^$/q'
	
	echo "\'\'\'"
done

