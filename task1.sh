#!/bin/bash
BASE="$HOME/OS_Project"

mkdir -p "$BASE/files" "$BASE/backup" "$BASE/documents"

echo "First file" > "$BASE/files/file1.txt"
echo "Second file" > "$BASE/files/file2.txt"

cp "$BASE/files/file1.txt" "$BASE/backup/"
mv "$BASE/files/file2.txt" "$BASE/documents/"
mv "$BASE/backup/file1.txt" "$BASE/backup/renamed.txt"

mkdir -p "$BASE/test"
touch "$BASE/test/delete.txt"
rm "$BASE/test/delete.txt"
rmdir "$BASE/test"

echo "Project structure:"
find "$BASE" -maxdepth 2 -type f
