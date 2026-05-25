#!/usr/bin/env bash

if ! command -v rsync >/dev/null 2>&1; then
	echo "[ERROR] rsync not installed." >&2
	exit 1
fi

DIRS=".dotfiles documents/personal music personal pictures"
DIR_BACKUP="/mnt/files"

for dir in $DIRS; do
	rsync -av --delete "${HOME}/${dir}/" "${DIR_BACKUP}/${dir}/"
done

