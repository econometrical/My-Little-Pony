#!/bin/bash
output=$2
input=$1
ponies=("Twilight Sparkle" "Rarity" "Pinkie Pie" "Rainbow Dash" "Fluttershy")
totall $(($(csvtool -t ',' height $input) - 1))

for pony in "${ponies[@]}"
do
	echo -e "\n searching lines for $pony"
	value=$(csvtool -t ',' col 3  clean_dialog.csv | grep -i "$pony" | wc -l)
	echo -e "Line spoved by $pony: $value\n"
	echo "$pony, $value" > $output
done
