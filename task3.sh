#!/bin/bash
BASE="$HOME/OS_Project/permissions"

mkdir -p "$BASE"
touch "$BASE/test.txt"

chmod 644 "$BASE/test.txt"
chmod 755 "$BASE"

echo "Current user:"
whoami

echo "User and group information:"
id

echo "Groups:"
groups

echo "File permissions:"
ls -l "$BASE/test.txt"

echo "Directory permissions:"
ls -ld "$BASE"
