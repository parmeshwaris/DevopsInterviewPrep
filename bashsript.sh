#!/bin/bash

# ============================================
# Script Name: cleanup_old_files.sh
# Description: Delete files older than 30 days
# Author: DevOps Script
# ============================================

# Exit if any command fails
set -e

# Variables
DIRECTORY="/var/log"
DAYS=30
LOGFILE="/var/log/cleanup_script.log"
DRYRUN=false

# Check if directory exists
if [ ! -d "$DIRECTORY" ]; then
    echo "Directory does not exist: $DIRECTORY"
    exit 1
fi

# Start logging
echo "----------------------------------------" >> $LOGFILE
echo "Cleanup started at $(date)" >> $LOGFILE
echo "Target Directory: $DIRECTORY" >> $LOGFILE
echo "Deleting files older than $DAYS days" >> $LOGFILE

# If dry run enabled
if [ "$DRYRUN" = true ]; then
    echo "Running in DRY RUN mode (No files will be deleted)"
    find "$DIRECTORY" -type f -mtime +$DAYS
else
    # Find and delete files
    find "$DIRECTORY" -type f -mtime +$DAYS -print -exec rm -f {} \; >> $LOGFILE 2>&1
fi

echo "Cleanup completed at $(date)" >> $LOGFILE
echo "----------------------------------------" >> $LOGFILE

exit 0
