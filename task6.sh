#!/bin/bash

show_files() {
    ls -R "$HOME/OS_Project"
}

show_report() {
    if [ -f "$HOME/OS_Project/system_report.txt" ]; then
        cat "$HOME/OS_Project/system_report.txt"
    else
        echo "Report not found."
    fi
}

create_backup() {
    SOURCE="$HOME/OS_Project/files"
    BACKUP="$HOME/OS_Project/backup"
    DATE=$(date +%Y-%m-%d_%H-%M-%S)

    if [ -d "$SOURCE" ]; then
        mkdir -p "$BACKUP"
        cp -r "$SOURCE" "$BACKUP/menu_backup_$DATE"
        echo "Backup completed."
    else
        echo "Source directory not found."
    fi
}

while true
do
    echo " "
    echo "===== OS PROJECT MENU ====="
    echo "1. Show project files"
    echo "2. Show system report"
    echo "3. Create backup"
    echo "4. Exit"
    echo " "
    read -p "Enter your choice: " choice

    case $choice in
        1)
            show_files
            ;;
        2)
            show_report
            ;;
        3)
            create_backup
            ;;
        4)
            echo "Goodbye."
            break
            ;;
        *)
            echo "Invalid choice. Try again."
            ;;
    esac
done
