#!/usr/bin/env bash

# Disk Monitor Script
# Author: Likhita Bandaru

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

THRESHOLD=80

echo -e "${BLUE}=================================================${NC}"
echo -e "${BLUE}          Disk Usage & Space Monitor             ${NC}"
echo -e "${BLUE}=================================================${NC}"

# Check general disk usage
echo -e "\n${YELLOW}[1] Scanning Mounted Filesystems...${NC}"
df -h | grep -E '^/dev/' | while read -r line; do
    usage=$(echo "$line" | awk '{print $5}' | sed 's/%//')
    filesystem=$(echo "$line" | awk '{print $1}')
    mountpoint=$(echo "$line" | awk '{print $6}')
    size=$(echo "$line" | awk '{print $2}')
    used=$(echo "$line" | awk '{print $3}')
    avail=$(echo "$line" | awk '{print $4}')

    if [ "$usage" -ge "$THRESHOLD" ]; then
        echo -e "${RED}⚠️ WARNING: High usage on $filesystem ($mountpoint) -> ${usage}% used ($used/$size)${NC}"
    else
        echo -e "${GREEN}✓ OK: $filesystem ($mountpoint) -> ${usage}% used ($used/$size, $avail free)${NC}"
    fi
done

# Analyze largest files in current directory or user-supplied directory
TARGET_DIR="${1:-.}"
echo -e "\n${YELLOW}[2] Scanning Top 10 Largest Files/Folders in: $TARGET_DIR${NC}"
if [ -d "$TARGET_DIR" ]; then
    # du -ah will list all files/folders; we sort -rh and take the top 10
    # Note: Redirect errors to /dev/null for clean output (e.g. permission denied)
    du -sh "$TARGET_DIR"/* 2>/dev/null | sort -rh | head -n 10
else
    echo -e "${RED}[Error] Directory $TARGET_DIR does not exist.${NC}"
fi

echo -e "\n${BLUE}=================================================${NC}"
