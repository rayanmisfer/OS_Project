#!/bin/bash

PROJECT="$HOME/OS_Project"

show_files() {
    echo "Project files:"
    if find "$PROJECT" -type f; then
        echo "Files displayed."
    else
        echo "Could not display files."
    fi
}

show_report() {
    if [ -f "$PROJECT/system_report.txt" ]; then
        cat "$PROJECT/system_report.txt"
    else
        echo "System report not found."
    fi
}

create_backup() {
    SOURCE="$PROJECT/files"
    BACKUP="$PROJECT/backup"
    DATE=$(date +%Y-%m-%d_%H-%M-%S)

    if [ ! -d "$SOURCE" ]; then
        echo "Source directory does not exist."
        return 1
    fi

    mkdir -p "$BACKUP" || return 1

    if cp -r "$SOURCE" "$BACKUP/backup_$DATE"; then
        echo "Backup completed successfully."
    else
        echo "Backup failed."
        return 1
    fi
}

search_files() {
    echo "Enter file name:"
    read -r NAME

    if [ -z "$NAME" ]; then
        echo "Invalid input."
        return 1
    fi

    find "$PROJECT" -type f -name "$NAME"
}

if [ "$1" = "report" ]; then
    show_report
    exit $?
fi

while true
do
    echo "===== Project Menu ====="
    echo "1. Show project files"
    echo "2. Show system report"
    echo "3. Create backup"
    echo "4. Search for a file"
    echo "5. Exit"
    read -r -p "Choose an option: " CHOICE

    case "$CHOICE" in
        1) show_files ;;
        2) show_report ;;
        3) create_backup ;;
        4) search_files ;;
        5) echo "Goodbye."; break ;;
        *) echo "Invalid choice. Try again." ;;
    esac
done
