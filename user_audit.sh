#!/usr/bin/env bash

# User & Permission Audit Script
# Author: Likhita Bandaru

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}=================================================${NC}"
echo -e "${BLUE}           User & Permission Audit               ${NC}"
echo -e "${BLUE}=================================================${NC}"

# Current Active Users
echo -e "\n${YELLOW}[1] Currently Logged-in Users:${NC}"
who

# Check for World-Writable Files
TARGET_DIR="${1:-.}"
echo -e "\n${YELLOW}[2] Auditing World-Writable Files in: $TARGET_DIR${NC}"
echo "Searching (excluding typical system folders if root)..."

# Finding world-writable files in target directory
ww_files=$(find "$TARGET_DIR" -maxdepth 3 -perm -o+w -type f 2>/dev/null)

if [ -z "$ww_files" ]; then
    echo -e "${GREEN}✓ No world-writable files found in target scope.${NC}"
else
    echo -e "${RED}⚠️ Found world-writable files (Security Concern):${NC}"
    echo "$ww_files" | sed 's/^/  - /'
fi

# Check sudo privileges for the current user
echo -e "\n${YELLOW}[3] Current User Sudo Privileges Info:${NC}"
echo "Current User: $(whoami)"
echo "Groups: $(groups)"

echo -e "\n${BLUE}=================================================${NC}"
