#!/bin/bash

# Test script for Spring Boot Native application endpoints

BASE_URL="http://localhost:8080"

echo "🧪 Testing Spring Boot Native application endpoints..."
echo ""

# Test home endpoint
echo "Testing GET /"
curl -s $BASE_URL/ | jq '.' || echo "Response: $(curl -s $BASE_URL/)"
echo ""

# Test hello endpoint
echo "Testing GET /hello/World"
curl -s $BASE_URL/hello/World | jq '.' || echo "Response: $(curl -s $BASE_URL/hello/World)"
echo ""

# Test health endpoint
echo "Testing GET /health"
curl -s $BASE_URL/health | jq '.' || echo "Response: $(curl -s $BASE_URL/health)"
echo ""

echo "✅ All endpoints tested!"