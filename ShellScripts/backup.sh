#!/bin/bash
# Author: Tanuj Maan

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

mkdir -p ~/DeveloperPortfolio_Backups

timestamp=$(date +"%Y-%m-%d_%H-%M-%S")
filename="backup_$timestamp.tar.gz"

tar -czf ~/DeveloperPortfolio_Backups/"$filename" -C "$(dirname "$1")" "$(basename "$1")"

size=$(du -h ~/DeveloperPortfolio_Backups/"$filename" | awk '{print $1}')

echo "Backup created successfully: $filename"
echo "Backup size: $size"

echo "$timestamp - Backup successful: $filename ($size)" >> ~/DeveloperPortfolio_Backups/backup.log
