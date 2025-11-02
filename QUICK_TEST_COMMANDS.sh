#!/bin/bash

# ===================================================================
# STYLZE AI PLATFORM - QUICK TEST COMMANDS
# ===================================================================
# Run these commands to quickly test all services
# ===================================================================

echo "🧪 STYLZE AI PLATFORM - QUICK TESTS"
echo "===================================="
echo ""

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m'

# 1. Check all services are running
echo -e "${BLUE}📊 Checking Service Health...${NC}"
echo "--------------------------------"
curl -s http://localhost:3001/health > /dev/null && echo -e "${GREEN}✅ User Service (3001)${NC}" || echo -e "${RED}❌ User Service (3001)${NC}"
curl -s http://localhost:3002/ > /dev/null && echo -e "${GREEN}✅ Wardrobe Service (3002)${NC}" || echo -e "${RED}❌ Wardrobe Service (3002)${NC}"
curl -s http://localhost:3003/health > /dev/null && echo -e "${GREEN}✅ Avatar Service (3003)${NC}" || echo -e "${RED}❌ Avatar Service (3003)${NC}"
curl -s http://localhost:8000/health > /dev/null && echo -e "${GREEN}✅ AI Service (8000)${NC}" || echo -e "${RED}❌ AI Service (8000)${NC}"
curl -s http://localhost:3004/health > /dev/null && echo -e "${GREEN}✅ Recommendation Service (3004)${NC}" || echo -e "${RED}❌ Recommendation Service (3004)${NC}"
echo ""

# 2. Register a test user
echo -e "${BLUE}👤 Test 1: Register New User${NC}"
echo "--------------------------------"
REGISTER_RESPONSE=$(curl -s -X POST http://localhost:3001/api/v1/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "quicktest@stylze.ai",
    "password": "TestPass123!",
    "name": "Quick Test User"
  }')
echo "$REGISTER_RESPONSE" | jq '.' 2>/dev/null || echo "$REGISTER_RESPONSE"
echo ""

# 3. Login
echo -e "${BLUE}🔐 Test 2: User Login${NC}"
echo "--------------------------------"
LOGIN_RESPONSE=$(curl -s -X POST http://localhost:3001/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "quicktest@stylze.ai",
    "password": "TestPass123!"
  }')
echo "$LOGIN_RESPONSE" | jq '.' 2>/dev/null || echo "$LOGIN_RESPONSE"
TOKEN=$(echo "$LOGIN_RESPONSE" | jq -r '.accessToken' 2>/dev/null)
echo ""

# 4. Add wardrobe item
echo -e "${BLUE}👕 Test 3: Add Wardrobe Item${NC}"
echo "--------------------------------"
WARDROBE_RESPONSE=$(curl -s -X POST http://localhost:3002/api/v1/wardrobe/items \
  -H "Content-Type: application/json" \
  -d '{
    "user_id": "quicktest@stylze.ai",
    "name": "Black T-Shirt",
    "category": "shirt",
    "color": "black",
    "brand": "Test Brand"
  }')
echo "$WARDROBE_RESPONSE" | jq '.' 2>/dev/null || echo "$WARDROBE_RESPONSE"
echo ""

# 5. Get wardrobe items
echo -e "${BLUE}👗 Test 4: Get Wardrobe Items${NC}"
echo "--------------------------------"
curl -s "http://localhost:3002/api/v1/wardrobe/items?user_id=quicktest@stylze.ai" | jq '.' 2>/dev/null || curl -s "http://localhost:3002/api/v1/wardrobe/items?user_id=quicktest@stylze.ai"
echo ""

# 6. Test AI service
echo -e "${BLUE}🤖 Test 5: AI Outfit Recommendation${NC}"
echo "--------------------------------"
AI_RESPONSE=$(curl -s -X POST http://localhost:8000/api/v1/generate/outfit \
  -H "Content-Type: application/json" \
  -d '{
    "user_id": "quicktest@stylze.ai",
    "occasion": "casual",
    "weather": "sunny",
    "temperature": 75
  }')
echo "$AI_RESPONSE" | jq '.' 2>/dev/null || echo "$AI_RESPONSE"
echo ""

# 7. Create avatar
echo -e "${BLUE}🎨 Test 6: Create 3D Avatar${NC}"
echo "--------------------------------"
AVATAR_RESPONSE=$(curl -s -X POST http://localhost:3003/api/v1/avatar/create \
  -H "Content-Type: application/json" \
  -d '{
    "userId": "quicktest@stylze.ai",
    "measurements": {
      "height": 170,
      "chest": 90,
      "waist": 75,
      "hips": 95
    },
    "bodyType": "athletic"
  }')
echo "$AVATAR_RESPONSE" | jq '.' 2>/dev/null || echo "$AVATAR_RESPONSE"
echo ""

# 8. Check database
echo -e "${BLUE}💾 Test 7: Database Check${NC}"
echo "--------------------------------"
echo "Users in database:"
PGPASSWORD=stylze_secure_password_2025 psql -h localhost -U stylze_user -d stylze_db -c "SELECT id, email, name FROM users ORDER BY created_at DESC LIMIT 5;" 2>/dev/null || echo "Database query failed"
echo ""

echo -e "${GREEN}✅ All tests completed!${NC}"
echo ""
echo "For more detailed testing, see MANUAL_TESTING_GUIDE.md"
