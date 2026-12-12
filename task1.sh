#!/bin/bash

PROJECT="$HOME/OS_Project"

mkdir -p "$PROJECT/files" "$PROJECT/backup" "$PROJECT/documents"

cd "$PROJECT" || exit 1

if [ ! -f files/file1.txt ]; then
    echo "This is file 1" > files/file1.txt
else
    echo "file1.txt already exists."
fi

if [ ! -f files/file2.txt ] && [ ! -f documents/file2.txt ]; then
    echo "This is file 2" > files/file2.txt
fi

if [ ! -f backup/file1_copy.txt ] && [ -f files/file1.txt ]; then
    cp files/file1.txt backup/file1_copy.txt
fi

if [ -f files/file2.txt ] && [ ! -f documents/file2.txt ]; then
    mv files/file2.txt documents/file2.txt
fi

if [ -f backup/file1_copy.txt ] && [ ! -f backup/renamed.txt ]; then
    mv backup/file1_copy.txt backup/renamed.txt
fi

echo "Test file" > files/delete_me.txt

if [ -f files/delete_me.txt ]; then
    rm files/delete_me.txt
    echo "Designated test file removed."
fi

echo "Project directory:"
find "$PROJECT" -maxdepth 2 -print

echo "Task 1 completed."
