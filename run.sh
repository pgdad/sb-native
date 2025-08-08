#!/bin/bash

# Run script for Spring Boot Native application

set -e

echo "🚀 Starting Spring Boot Native application..."

# Check if image exists
if ! docker images sb-native:latest | grep -q sb-native; then
    echo "❌ Docker image 'sb-native:latest' not found."
    echo "Please build the application first:"
    echo "   ./build.sh"
    exit 1
fi

# Run the container
docker run --rm -p 8080:8080 sb-native:latest