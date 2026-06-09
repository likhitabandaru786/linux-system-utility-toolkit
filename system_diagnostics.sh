#!/usr/bin/env bash

# System Diagnostics Script
# Author: Likhita Bandaru

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}=================================================${NC}"
echo -e "${BLUE}             System Diagnostics Report           ${NC}"
echo -e "${BLUE}=================================================${NC}"
echo -e "Timestamp: $(date)"

# OS Info
echo -e "\n${YELLOW}[1] Operating System Information:${NC}"
if [ -f /etc/os-release ]; then
    grep -E '^(NAME|VERSION)=' /etc/os-release | sed 's/"//g'
elif [ "$(uname)" == "Darwin" ]; then
    echo "OS: macOS ($(sw_vers -productVersion))"
else
    echo "OS: $(uname -sr)"
fi

# CPU Load
echo -e "\n${YELLOW}[2] CPU Load Profile:${NC}"
if [ "$(uname)" == "Darwin" ]; then
    sysctl -n machdep.cpu.brand_string 2>/dev/null || echo "CPU model info unavailable"
    sysctl -n hw.ncpu | xargs echo "Cores:"
    uptime | awk -F'load averages:' '{ print "Load Average (1m, 5m, 15m):" $2 }'
else
    lscpu | grep -E "Model name|Core\(s\) per socket|Socket\(s\)"
    uptime | awk -F'load average:' '{ print "Load Average (1m, 5m, 15m):" $2 }'
fi

# Memory Profile
echo -e "\n${YELLOW}[3] Memory (RAM) Consumption:${NC}"
if [ "$(uname)" == "Darwin" ]; then
    # Simple macOS memory report
    vm_stat | perl -ne '/page size of (\d+) bytes/ && ($size=$1); /Pages free:\s+(\d+)/ && printf("Free memory: %.2f GB\n", ($1*$size)/1024/1024/1024); /Pages active:\s+(\d+)/ && printf("Active memory: %.2f GB\n", ($1*$size)/1024/1024/1024);'
else
    free -h
fi

# Network Connection Info
echo -e "\n${YELLOW}[4] Network Diagnostics:${NC}"
echo "IP Addresses:"
if [ "$(uname)" == "Darwin" ]; then
    ifconfig -l | xargs -n1 ipconfig getifaddr 2>/dev/null || ifconfig | grep "inet " | grep -v 127.0.0.1
else
    ip -brief addr show 2>/dev/null || ifconfig | grep -E "inet |inst "
fi

echo -n "Internet Connection Status: "
if ping -c 1 -t 3 8.8.8.8 &>/dev/null; then
    echo -e "${GREEN}Connected (Ping to Google DNS OK)${NC}"
else
    echo -e "${RED}Disconnected (Ping to Google DNS Failed)${NC}"
fi

echo -e "\n${BLUE}=================================================${NC}"
