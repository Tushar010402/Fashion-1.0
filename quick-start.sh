#!/bin/bash

# Quick start script for Stylze services
cd "$(dirname "$0")"

# Load environment variables
if [ -f .env.local ]; then
    set -a
    source .env.local
    set +a
fi

echo "Starting services..."

# User Service
cd ai-styling-backend/services/user-service
node production-server.js > ../../../logs/user.log 2>&1 &
echo $! > ../../../logs/user.pid
cd ../../..
echo "✓ User Service started (PID: $(cat logs/user.pid))"

# Wardrobe Service
cd ai-styling-backend/services/wardrobe-service
python3 simple_wardrobe.py > ../../../logs/wardrobe.log 2>&1 &
echo $! > ../../../logs/wardrobe.pid
cd ../../..
echo "✓ Wardrobe Service started (PID: $(cat logs/wardrobe.pid))"

# Avatar Service
cd ai-styling-backend/services/avatar-service
node simple-avatar-service.js > ../../../logs/avatar.log 2>&1 &
echo $! > ../../../logs/avatar.pid
cd ../../..
echo "✓ Avatar Service started (PID: $(cat logs/avatar.pid))"

# AI Service
cd ai-styling-ai/src
python3 fixed_ai_service.py > ../../logs/ai.log 2>&1 &
echo $! > ../../logs/ai.pid
cd ../..
echo "✓ AI Service started (PID: $(cat logs/ai.pid))"

# Recommendation Service
cd ai-styling-backend/services/recommendation-service
node simple-graphql-server.js > ../../../logs/recommendation.log 2>&1 &
echo $! > ../../../logs/recommendation.pid
cd ../../..
echo "✓ Recommendation Service started (PID: $(cat logs/recommendation.pid))"

# Notification Service
cd ai-styling-backend/services/notification-service
node index.js > ../../../logs/notification.log 2>&1 &
echo $! > ../../../logs/notification.pid
cd ../../..
echo "✓ Notification Service started (PID: $(cat logs/notification.pid))"

echo ""
echo "Waiting for services to initialize..."
sleep 10

echo ""
echo "Service Status:"
echo "---------------"
curl -s http://localhost:3001/health > /dev/null && echo "✓ User Service (3001): RUNNING" || echo "✗ User Service (3001): FAILED"
curl -s http://localhost:3002/health > /dev/null && echo "✓ Wardrobe Service (3002): RUNNING" || echo "✗ Wardrobe Service (3002): FAILED"
curl -s http://localhost:3003/health > /dev/null && echo "✓ Avatar Service (3003): RUNNING" || echo "✗ Avatar Service (3003): FAILED"
curl -s http://localhost:8000/health > /dev/null && echo "✓ AI Service (8000): RUNNING" || echo "✗ AI Service (8000): FAILED"
curl -s http://localhost:3004/health > /dev/null && echo "✓ Recommendation Service (3004): RUNNING" || echo "✗ Recommendation Service (3004): FAILED"
curl -s http://localhost:3005/health > /dev/null && echo "✓ Notification Service (3005): RUNNING" || echo "✗ Notification Service (3005): FAILED"

echo ""
echo "Logs: ./logs/"
echo "Stop: ./stop-services.sh"
