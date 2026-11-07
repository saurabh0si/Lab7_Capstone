#!/bin/bash
# backup.sh - backup and restore a directory
# backup  : ./backup.sh <source_dir> <backup_dir>
# restore : ./backup.sh -r <archive_file> <restore_dir>

if [ "$1" = "-r" ]; then
    archive=$2
    restore_dir=$3

    if [ -z "$archive" ] || [ -z "$restore_dir" ]; then
        echo "Usage: $0 -r <archive_file> <restore_dir>"
        exit 1
    fi

    if [ ! -f "$archive" ]; then
        echo "Error: archive file $archive not found"
        exit 1
    fi

    mkdir -p "$restore_dir"
    tar -xzf "$archive" -C "$restore_dir"
    echo "Restore completed in $restore_dir"
    exit 0
fi

source_dir=$1
backup_dir=$2

if [ -z "$source_dir" ] || [ -z "$backup_dir" ]; then
    echo "Usage: $0 <source_dir> <backup_dir>"
    exit 1
fi

if [ ! -d "$source_dir" ]; then
    echo "Error: source directory $source_dir does not exist"
    exit 1
fi

mkdir -p "$backup_dir"

name=$(basename "$source_dir")
time_stamp=$(date +%Y%m%d_%H%M%S)
archive="$backup_dir/${name}_$time_stamp.tar.gz"

tar -czf "$archive" -C "$(dirname "$source_dir")" "$name"

if [ $? -eq 0 ]; then
    echo "Backup successful: $archive"
    echo "Size: $(du -h "$archive" | cut -f1)"
else
    echo "Error: backup failed"
    exit 1
fi
