#!/bin/bash
if [ -z "$1" ]; then echo "Viga: Anna kausta nimi!"; exit 1; fi
DIR=$1
if [ ! -d "$DIR" ]; then echo "Viga: Kausta ei ole!"; exit 1; fi
FILE=$(ls "$DIR" | shuf -n 1)
FULL_PATH="$DIR/$FILE"
NOW=$(date "+%Y-%m-%d %H:%M:%S")
CTIME=$(date -r "$FULL_PATH" "+%Y-%m-%d %H:%M:%S")
FILENAME=$(basename -- "$FILE")
EXT="${FILENAME##*.}"
NAME_NO_EXT="${FILENAME%.*}"
PARTS=$(echo "$NAME_NO_EXT" | tr '_' ',')
SIZE=$(stat -c%s "$FULL_PATH")
echo "$NOW | $CTIME | $FILENAME | $PARTS | $EXT | $SIZE" >> results.txt