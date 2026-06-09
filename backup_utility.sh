#!/usr/bin/env bash

# File Backup Utility
# Author: Likhita Bandaru

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}=================================================${NC}"
echo -e "${BLUE}               Backup Utility                    ${NC}"
echo -e "${BLUE}=================================================${NC}"

if [ "$#" -lt 2 ]; then
    echo -e "Usage: $0 <source_directory> <backup_destination> [max_backups_to_retain]"
    echo -e "Example: $0 ./src ./backups 5"
    exit 1
fi

SRC_DIR="$1"
DEST_DIR="$2"
MAX_BACKUPS="${3:-5}"

if [ ! -d "$SRC_DIR" ]; then
    echo -e "${RED}[Error] Source directory '$SRC_DIR' does not exist.${NC}"
    exit 1
fi

mkdir -p "$DEST_DIR"

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="${DEST_DIR}/backup_${TIMESTAMP}.tar.gz"

echo -e "${YELLOW}Source: ${SRC_DIR}${NC}"
echo -e "${YELLOW}Destination: ${DEST_DIR}${NC}"
echo -e "Compressing directory..."

tar -czf "$BACKUP_FILE" -C "$(dirname "$SRC_DIR")" "$(basename "$SRC_DIR")" 2>/dev/null

if [ $? -eq 0 ]; then
    SIZE=$(du -h "$BACKUP_FILE" | awk '{print $1}')
    echo -e "${GREEN}✓ Backup created successfully!${NC}"
    echo -e "File: $BACKUP_FILE ($SIZE)"
    
    # Audit backups to delete old ones if limit is exceeded
    echo -e "\nManaging backup retention (Max Backups: $MAX_BACKUPS)..."
    backup_count=$(find "$DEST_DIR" -name "backup_*.tar.gz" | wc -l | tr -d ' ')
    if [ "$backup_count" -gt "$MAX_BACKUPS" ]; then
        excess=$((backup_count - MAX_BACKUPS))
        echo -e "${YELLOW}Found $backup_count backups. Deleting oldest $excess backup(s)...${NC}"
        # List backups ordered by time (oldest first) and delete the excess
        find "$DEST_DIR" -name "backup_*.tar.gz" -type f | sort | head -n "$excess" | while read -r old_backup; do
            rm -f "$old_backup"
            echo "Deleted old backup: $(basename "$old_backup")"
        done
    else
        echo "Under retention limit. Active backups: $backup_count"
    fi
else
    echo -e "${RED}[Error] Backup compression failed.${NC}"
    exit 1
fi

echo -e "\n${BLUE}=================================================${NC}"
