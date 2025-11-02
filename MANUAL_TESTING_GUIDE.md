# 🧪 STYLZE AI PLATFORM - MANUAL TESTING GUIDE

**Last Updated:** November 1, 2025
**Platform Status:** ✅ ALL SERVICES RUNNING

---

## 📋 QUICK START

### 1. Start All Services
```bash
cd /Users/macbookpro/Desktop/Personal_Stylze
./quick-start.sh
```

### 2. Verify Services Are Running
```bash
# Check all service health endpoints
curl http://localhost:3001/health  # User Service
curl http://localhost:3002/        # Wardrobe Service
curl http://localhost:3003/health  # Avatar Service
curl http://localhost:8000/health  # AI Service
curl http://localhost:3004/health  # Recommendation Service
curl http://localhost:3005/health  # Notification Service
```

### 3. Service URLs
| Service | URL | Documentation |
|---------|-----|---------------|
| **User Service** | http://localhost:3001 | Authentication, profiles |
| **Wardrobe Service** | http://localhost:3002 | http://localhost:3002/docs |
| **Avatar Service** | http://localhost:3003 | 3D avatars, virtual try-on |
| **AI Service** | http://localhost:8000 | http://localhost:8000/docs |
| **Recommendation Service** | http://localhost:3004 | GraphQL: http://localhost:3004/graphql |
| **Notification Service** | http://localhost:3005 | Push notifications |

---

## 🔐 PHASE 1: AUTHENTICATION TESTING

### Test 1.1: User Registration
```bash
curl -X POST http://localhost:3001/api/v1/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@stylze.ai",
    "password": "SecurePass123!",
    "name": "Test User"
  }'
```

**Expected Response:**
```json
{
  "success": true,
  "message": "User registered successfully",
  "user": {
    "id": "...",
    "email": "test@stylze.ai",
    "name": "Test User"
  },
  "accessToken": "eyJ...",
  "refreshToken": "eyJ..."
}
```

### Test 1.2: User Login
```bash
curl -X POST http://localhost:3001/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@stylze.ai",
    "password": "SecurePass123!"
  }'
```

**Expected Response:**
```json
{
  "success": true,
  "user": {...},
  "accessToken": "eyJ...",
  "refreshToken": "eyJ..."
}
```

### Test 1.3: Get User Profile (Authenticated)
```bash
# Save the token from login response
TOKEN="your_access_token_here"

curl -X GET http://localhost:3001/api/v1/users/profile \
  -H "Authorization: Bearer $TOKEN"
```

---

## 👕 PHASE 2: WARDROBE MANAGEMENT TESTING

### Test 2.1: View Wardrobe Items
```bash
curl -X GET http://localhost:3002/api/v1/wardrobe/items?user_id=test_user
```

**Expected Response:**
```json
{
  "items": [
    {
      "id": 1,
      "name": "Blue Shirt",
      "category": "shirt",
      "color": "blue",
      "image_url": "..."
    }
  ]
}
```

### Test 2.2: Add Wardrobe Item
```bash
curl -X POST http://localhost:3002/api/v1/wardrobe/items \
  -H "Content-Type: application/json" \
  -d '{
    "user_id": "test_user",
    "name": "Black Jeans",
    "category": "pants",
    "color": "black",
    "brand": "Levi's",
    "size": "32"
  }'
```

### Test 2.3: Upload Clothing Image
```bash
curl -X POST http://localhost:3002/api/v1/wardrobe/items/upload \
  -F "file=@/path/to/your/image.jpg" \
  -F "user_id=test_user" \
  -F "category=shirt"
```

---

## 🤖 PHASE 3: AI ANALYSIS TESTING

### Test 3.1: Health Check (Verify Gemini AI is configured)
```bash
curl http://localhost:8000/health
```

**Expected Response:**
```json
{
  "status": "healthy",
  "ai_service": "gemini",
  "real_ai": true,
  "timestamp": "2025-11-01T..."
}
```

### Test 3.2: Body Analysis
```bash
# Use a base64 encoded image or URL
curl -X POST http://localhost:8000/api/v1/analyze/body \
  -H "Content-Type: application/json" \
  -d '{
    "user_id": "test_user",
    "image_data": "base64_encoded_image_here",
    "preferences": {
      "style": "casual"
    }
  }'
```

**Expected Response:**
```json
{
  "body_type": "athletic",
  "measurements": {...},
  "recommendations": [...],
  "ai_analysis": true
}
```

### Test 3.3: Skin Tone Analysis
```bash
curl -X POST http://localhost:8000/api/v1/analyze/skin-tone \
  -H "Content-Type: application/json" \
  -d '{
    "user_id": "test_user",
    "image_data": "base64_encoded_image"
  }'
```

### Test 3.4: Generate Outfit Recommendations
```bash
curl -X POST http://localhost:8000/api/v1/generate/outfit \
  -H "Content-Type: application/json" \
  -d '{
    "user_id": "test_user",
    "occasion": "casual",
    "weather": "sunny",
    "temperature": 75
  }'
```

**Expected Response:**
```json
{
  "outfit": {
    "top": {...},
    "bottom": {...},
    "shoes": {...}
  },
  "reasoning": "AI-generated explanation",
  "confidence": 0.95
}
```

---

## 🎨 PHASE 4: 3D AVATAR TESTING

### Test 4.1: Create 3D Avatar
```bash
curl -X POST http://localhost:3003/api/v1/avatar/create \
  -H "Content-Type: application/json" \
  -d '{
    "userId": "test_user",
    "measurements": {
      "height": 175,
      "chest": 95,
      "waist": 80,
      "hips": 95
    },
    "bodyType": "athletic"
  }'
```

**Expected Response:**
```json
{
  "success": true,
  "avatar": {
    "id": "avatar_123",
    "userId": "test_user",
    "meshData": {...},
    "version": 1
  }
}
```

### Test 4.2: Virtual Try-On
```bash
curl -X POST http://localhost:3003/api/v1/avatar/try-on \
  -H "Content-Type: application/json" \
  -d '{
    "avatarId": "avatar_123",
    "clothingId": "item_456",
    "viewAngle": "front"
  }'
```

### Test 4.3: Animate Avatar
```bash
curl -X POST http://localhost:3003/api/v1/avatar/animate \
  -H "Content-Type: application/json" \
  -d '{
    "avatarId": "avatar_123",
    "animation": "walk",
    "duration": 3
  }'
```

---

## 📈 PHASE 5: RECOMMENDATION SERVICE (GraphQL)

### Test 5.1: Access GraphQL Playground
Open in browser: http://localhost:3004/graphql

### Test 5.2: Get Daily Outfits (GraphQL Query)
```graphql
query {
  getDailyOutfits(userId: "test_user", count: 3) {
    id
    occasion
    items {
      id
      name
      category
    }
    reasoning
    confidence
  }
}
```

### Test 5.3: Generate Outfit (GraphQL Mutation)
```graphql
mutation {
  generateOutfit(input: {
    userId: "test_user"
    occasion: CASUAL
    weather: "sunny"
    temperature: 75
  }) {
    id
    items {
      name
      category
    }
    reasoning
  }
}
```

### Test 5.4: Rate Outfit
```graphql
mutation {
  rateOutfit(input: {
    userId: "test_user"
    outfitId: "outfit_123"
    rating: 5
    feedback: "Perfect for the occasion!"
  }) {
    success
    message
  }
}
```

---

## 📧 PHASE 6: NOTIFICATION TESTING

### Test 6.1: Health Check
```bash
curl http://localhost:3005/health
```

### Test 6.2: Send Test Notification
```bash
curl -X POST http://localhost:3005/api/v1/notifications/send \
  -H "Content-Type: application/json" \
  -d '{
    "userId": "test_user",
    "type": "outfit_ready",
    "title": "Your outfit is ready!",
    "message": "Check out your personalized outfit recommendations",
    "priority": "high"
  }'
```

---

## 🔄 PHASE 7: END-TO-END WORKFLOW TESTING

### Complete User Journey
```bash
# 1. Register user
REGISTER_RESPONSE=$(curl -s -X POST http://localhost:3001/api/v1/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"journey@test.com","password":"Test123!","name":"Journey User"}')

# 2. Extract token
TOKEN=$(echo $REGISTER_RESPONSE | jq -r '.accessToken')

# 3. Add wardrobe items
curl -X POST http://localhost:3002/api/v1/wardrobe/items \
  -H "Content-Type: application/json" \
  -d '{"user_id":"journey@test.com","name":"White T-Shirt","category":"shirt","color":"white"}'

# 4. Generate AI recommendations
curl -X POST http://localhost:8000/api/v1/generate/outfit \
  -H "Content-Type: application/json" \
  -d '{"user_id":"journey@test.com","occasion":"casual","weather":"sunny"}'

# 5. Create 3D avatar
curl -X POST http://localhost:3003/api/v1/avatar/create \
  -H "Content-Type: application/json" \
  -d '{"userId":"journey@test.com","measurements":{"height":170,"chest":90}}'
```

---

## 📊 MONITORING & DEBUGGING

### View Service Logs
```bash
# View all logs
tail -f logs/*.log

# View specific service
tail -f logs/user.log
tail -f logs/ai.log
tail -f logs/wardrobe.log
```

### Check Service Processes
```bash
ps aux | grep -E "node|python" | grep -E "3001|3002|3003|8000"
```

### Check Port Usage
```bash
lsof -ti:3001,3002,3003,3004,3005,8000
```

### Stop All Services
```bash
./stop-services.sh
```

---

## 🐛 TROUBLESHOOTING

### Service Won't Start
1. Check logs: `tail -50 logs/[service].log`
2. Check port availability: `lsof -ti:PORT`
3. Kill conflicting process: `kill -9 $(lsof -ti:PORT)`
4. Restart: `./quick-start.sh`

### Database Connection Issues
```bash
# Test PostgreSQL connection
PGPASSWORD=stylze_secure_password_2025 psql -h localhost -U stylze_user -d stylze_db -c "SELECT 1"

# Start PostgreSQL if not running
docker-compose up -d postgres
```

### AI Service Not Responding
1. Check Gemini API key in `.env.local`
2. Check logs: `tail -50 logs/ai.log`
3. Verify port 8000 is free
4. Test endpoint: `curl http://localhost:8000/health`

---

## ✅ TEST CHECKLIST

- [ ] All 6 services started successfully
- [ ] User registration works
- [ ] User login works
- [ ] Can add wardrobe items
- [ ] Can view wardrobe items
- [ ] AI service responds (real Gemini AI)
- [ ] Body analysis works
- [ ] Outfit recommendations work
- [ ] 3D avatar creation works
- [ ] GraphQL queries work
- [ ] Notifications can be sent
- [ ] End-to-end workflow completes

---

## 📞 SUPPORT

**Logs Location:** `/Users/macbookpro/Desktop/Personal_Stylze/logs/`
**Config File:** `.env.local`
**Start Script:** `./quick-start.sh`
**Stop Script:** `./stop-services.sh`

**Service Status Command:**
```bash
curl -s http://localhost:3001/health && echo "✓ User Service" || echo "✗ User Service"
curl -s http://localhost:3002/ && echo "✓ Wardrobe Service" || echo "✗ Wardrobe Service"
curl -s http://localhost:3003/health && echo "✓ Avatar Service" || echo "✗ Avatar Service"
curl -s http://localhost:8000/health && echo "✓ AI Service" || echo "✗ AI Service"
curl -s http://localhost:3004/health && echo "✓ Recommendation Service" || echo "✗ Recommendation Service"
```

---

**🎉 Happy Testing!**
