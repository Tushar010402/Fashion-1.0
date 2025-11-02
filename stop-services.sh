#!/bin/bash

# ===================================================================
# STYLZE AI PLATFORM - SERVICE SHUTDOWN SCRIPT
# ===================================================================

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${YELLOW}Stopping all Stylze services...${NC}"

# Stop services by PID files
if [ -d "logs" ]; then
    for pidfile in logs/*.pid; do
        if [ -f "$pidfile" ]; then
            pid=$(cat "$pidfile")
            service=$(basename "$pidfile" .pid)
            if kill -0 $pid 2>/dev/null; then
                echo -e "Stopping $service (PID: $pid)..."
                kill $pid
                rm "$pidfile"
            fi
        fi
    done
fi

# Kill any remaining processes on our ports
for port in 3001 3002 3003 3004 3005 8000 3010; do
    pid=$(lsof -ti:$port 2>/dev/null)
    if [ ! -z "$pid" ]; then
        echo -e "Killing process on port $port (PID: $pid)..."
        kill -9 $pid 2>/dev/null || true
    fi
done

echo -e "${GREEN}✓ All services stopped${NC}"
