
#!/bin/bash

# Author: Vipul Sharma
# Roll Number: 2601730214
# Purpose: Create a compressed folder backup

# Check whether folder argument is provided
if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

# Check whether the folder exists
if [ ! -d "$1" ]; then
    echo "Error: Folder does not exist!"
    exit 1
fi

# Create backup directory
backup_dir="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$backup_dir"

# Generate timestamp
timestamp=$(date +"%Y-%m-%d_%H-%M-%S")

# Generate backup filename
folder_name=$(basename "$1")
backup_file="$backup_dir/backup_${timestamp}.tar.gz"

# Find source folder location
source_path=$(cd "$1" && pwd)
parent_dir=$(dirname "$source_path")
folder_name=$(basename "$source_path")

# Create compressed backup
tar -czf "$backup_file" -C "$parent_dir" "$folder_name"

# Check backup creation
if [ $? -eq 0 ]; then
    size=$(du -h "$backup_file" | awk '{print $1}')

    echo "Backup created successfully!"
    echo "Backup filename: $(basename "$backup_file")"
    echo "Backup size: $size"

    echo "$timestamp - Backup successful: $(basename "$backup_file") - Size: $size" >> "$backup_dir/backup.log"
else
    echo "Error: Backup creation failed!"
    echo "$timestamp - Backup failed" >> "$backup_dir/backup.log"
    exit 1
fi
