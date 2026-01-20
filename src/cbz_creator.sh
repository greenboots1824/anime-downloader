#!/bin/bash
if ! command -v zip >/dev/null 2>&1; then
	printf "[E] You don't have zip in your system"
	exit 1
fi

while getopts ":f:o:" OPT; do
	case "$OPT" in
		f)
			FOLDER="$OPTARG"
			;;
		o)
			OUTPUT="$OPTARG"
			;;
		\?)
			printf "[E] Invalid option: %s\n" "$OPTARG"
			exit 1
			;;
	esac
done

[[ -z "$FOLDER" || -z "$OUTPUT" ]] && exit 1

if [ ! -d "$FOLDER" ]; then
	printf "[E] %s isn't a folder\n" "$FOLDER"
	exit 1
elif [ ! -d "$OUTPUT" ]; then
	if [ ! -e "$OUTPUT" ]; then
		mkdir "$OUTPUT"
	else
		printf "[E] %s must to be a folder\n" "$FOLDER"
		exit 1
	fi
fi

for FOLDERS in $FOLDER/*; do
	[ ! -d "$FOLDERS" ] && continue

	DIRNAME=$(basename ${FOLDERS%/})
	FINAL_NAME="BOCCHI_THE_ROCK-$DIRNAME"
	
	if [ ! -f "$OUTPUT/$FINAL_NAME" ]; then
		printf "[*] Packing %s..." "$DIRNAME"
		zip -r -0 ${OUTPUT}/$FINAL_NAME.cbz ${FOLDERS}/* >/dev/null 2>&1
		printf "done!\n"
	fi
done
