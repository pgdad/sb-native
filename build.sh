#!/bin/bash

# Build script for Spring Boot application using Docker (regular JVM version)

set -e

echo "🔨 Building Spring Boot application with JVM..."

# Build Docker image
docker build -t sb-native:latest .

echo "✅ Build completed successfully!"
echo ""
echo "🚀 To run the application:"
echo "   ./run.sh"
echo ""
echo "Or use Docker Compose:"
echo "   docker-compose up"
echo ""
echo "💡 Note: This builds a regular JVM version."
echo "   For native compilation, use: ./build-native.sh (requires more time)"