#!/bin/bash
BASE='https://pic.readkakegurui.com/file/sancdn'
MANGA='bocchi-the-rock'
EXT='webp'

for CAP in {0..94}; do
	mkdir -p "chapter_$(printf "%03d" "$CAP")"
	for PAG in {1..40}; do
		if [ -e "./chapter_${CAP}/${PAG}.${EXT}" ]; then
			printf "[X] Chapter %s, Page %s is downloaded\n"
			continue
		fi

		URL="$BASE/$MANGA/chapter-$CAP/$PAG.$EXT"

		if curl -s -I "$URL" | grep 'HTTP/2 200' >/dev/null 2>&1; then
			CAP_NUM="$(printf "%03d" "$CAP")"
			PAG_NUM="$(printf "%03d" "$PAG")"

			printf "[V] Chapter %s, Page %s was founded!\n" "$CAP_NUM" "$PAG_NUM"

			SAVE="chapter_$CAP_NUM/$PAG_NUM.$EXT"
			wget -q "$URL" -O "$SAVE"
			sleep 0.3
		else
			printf "[X] Chapter %s Ends here\n" "$CAP"
			break
		fi
	done
done

