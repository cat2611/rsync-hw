#!/bin/bash

SOURCE="/root/"
DEST="/tmp/backup"
LOG="/var/log/syslog"

if rsync -a --delete --exclude='.*/' --checksum "$SOURCE" "$DEST" >> "$LOG" 2>&1; then
    logger -t "backup_home" "SUCCESS: Backup completed"
        echo "$(date): SUCCESS" >> "$LOG"
        echo "$(date): SUCCESS"
        ls -la /tmp/backup
        else
            logger -t "backup_home" "ERROR: Backup failed"
                echo "$(date): ERROR" >> "$LOG"
                    exit 1
                    fi