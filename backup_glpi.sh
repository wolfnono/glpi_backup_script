#!/bin/bash

DATE=$(date +"%Y-%m-%d_%H-%M-%S")

SOURCE_FILES="/var/www/glpi"
BACKUP_DIR="/path/to/your/local/backup/folder" 

DB_NAME="your_database_name"

CLOUD_REMOTE="YourRcloneRemoteName"
CLOUD_BUCKET="YourCloudFolderName"

mkdir -p "$BACKUP_DIR"

mysqldump --databases "$DB_NAME" > "$BACKUP_DIR/db_backup_$DATE.sql"

tar -czf "$BACKUP_DIR/files_backup_$DATE.tar.gz" "$SOURCE_FILES"

rclone copy "$BACKUP_DIR/db_backup_$DATE.sql" "$CLOUD_REMOTE:$CLOUD_BUCKET"
rclone copy "$BACKUP_DIR/files_backup_$DATE.tar.gz" "$CLOUD_REMOTE:$CLOUD_BUCKET"

find "$BACKUP_DIR" -type f -mtime +7 -delete