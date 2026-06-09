#!/usr/bin/env bash

# Linux System Utility Toolkit Dashboard
# Author: Likhita Bandaru

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_dashboard() {
    clear
    echo -e "${CYAN}=================================================${NC}"
    echo -e "${CYAN}        Linux System Utility Toolkit Dashboard   ${NC}"
    echo -e "${CYAN}=================================================${NC}"
    echo -e "  1. Disk Usage & Big File Scanner"
    echo -e "  2. System Diagnostics (CPU, RAM, Network)"
    echo -e "  3. Process Manager Interface"
    echo -e "  4. File Backup & Compression Utility"
    echo -e "  5. User & Permission Audit Checklist"
    echo -e "  6. Exit Dashboard"
    echo -e "${CYAN}=================================================${NC}"
}

press_enter() {
    echo -e "\nPress [Enter] key to return to dashboard..."
    read -r
}

while true; do
    show_dashboard
    read -p "Enter selection [1-6]: " choice
    case $choice in
        1)
            read -p "Enter path to scan (or press Enter for current directory): " path
            bash "${SCRIPT_DIR}/disk_monitor.sh" "$path"
            press_enter
            ;;
        2)
            bash "${SCRIPT_DIR}/system_diagnostics.sh"
            press_enter
            ;;
        3)
            bash "${SCRIPT_DIR}/process_manager.sh"
            press_enter
            ;;
        4)
            read -p "Enter source directory path: " src
            read -p "Enter backup target directory: " dest
            read -p "Enter max backups to retain [5]: " max
            bash "${SCRIPT_DIR}/backup_utility.sh" "$src" "$dest" "$max"
            press_enter
            ;;
        5)
            read -p "Enter scan directory (or press Enter for current directory): " audit_path
            bash "${SCRIPT_DIR}/user_audit.sh" "$audit_path"
            press_enter
            ;;
        6)
            echo -e "\nThank you for using the Linux System Utility Toolkit. Goodbye!"
            exit 0
            ;;
        *)
            echo -e "${RED}Invalid input. Choose a number between 1 and 6.${NC}"
            sleep 1.5
            ;;
    esac
done
