#!/usr/bin/env bash

# Process Management Script
# Author: Likhita Bandaru

# Colors
RED='\033;31m'
GREEN='\033;32m'
YELLOW='\033;33m'
BLUE='\033;34m'
NC='\033[0m'

echo -e "${BLUE}=================================================${NC}"
echo -e "${BLUE}               Process Manager                   ${NC}"
echo -e "${BLUE}=================================================${NC}"

show_menu() {
    echo -e "\n1. List Top 10 CPU Consuming Processes"
    echo -e "2. List Top 10 Memory Consuming Processes"
    echo -e "3. Search for Process by Name"
    echo -e "4. Terminate Process (Kill)"
    echo -e "5. Exit Manager"
}

list_cpu() {
    echo -e "\n${YELLOW}Top 10 CPU-consuming processes:${NC}"
    if [ "$(uname)" == "Darwin" ]; then
        ps -Ao pid,ppid,pcpu,pmem,comm -r | head -n 11
    else
        ps -eo pid,ppid,%cpu,%mem,cmd --sort=-%cpu | head -n 11
    fi
}

list_mem() {
    echo -e "\n${YELLOW}Top 10 Memory-consuming processes:${NC}"
    if [ "$(uname)" == "Darwin" ]; then
        ps -Ao pid,ppid,pcpu,pmem,comm -m | head -n 11
    else
        ps -eo pid,ppid,%cpu,%mem,cmd --sort=-%mem | head -n 11
    fi
}

search_process() {
    read -p "Enter process name pattern: " pattern
    if [ -z "$pattern" ]; then
        echo -e "${RED}Process name pattern cannot be empty.${NC}"
        return
    fi
    echo -e "\n${YELLOW}Search Results for '$pattern':${NC}"
    if [ "$(uname)" == "Darwin" ]; then
        ps -Ao pid,ppid,pcpu,pmem,comm | grep -i "$pattern" | grep -v grep
    else
        ps -eo pid,ppid,%cpu,%mem,cmd | grep -i "$pattern" | grep -v grep
    fi
}

kill_process() {
    read -p "Enter PID to terminate: " pid
    if [[ ! "$pid" =~ ^[0-9]+$ ]]; then
        echo -e "${RED}Error: PID must be a valid positive integer.${NC}"
        return
    fi

    # Check if process exists
    if ! kill -0 "$pid" 2>/dev/null; then
        echo -e "${RED}Error: Process with PID $pid does not exist or you do not have permissions to manage it.${NC}"
        return
    fi

    # Confirm kill
    read -p "Are you sure you want to terminate process $pid? (y/n): " confirm
    if [[ "$confirm" =~ ^[Yy]$ ]]; then
        kill "$pid" 2>/dev/null
        sleep 1
        if ! kill -0 "$pid" 2>/dev/null; then
            echo -e "${GREEN}✓ Process $pid successfully terminated.${NC}"
        else
            echo -e "${YELLOW}Process didn't terminate with SIGTERM. Attempting SIGKILL (kill -9)...${NC}"
            kill -9 "$pid" 2>/dev/null
            echo -e "${GREEN}✓ Process $pid killed.${NC}"
        fi
    else
        echo "Operation cancelled."
    fi
}

while true; do
    show_menu
    read -p "Select option (1-5): " opt
    case $opt in
        1) list_cpu ;;
        2) list_mem ;;
        3) search_process ;;
        4) kill_process ;;
        5) echo "Exiting Process Manager."; break ;;
        *) echo -e "${RED}Invalid selection.${NC}" ;;
    esac
done
