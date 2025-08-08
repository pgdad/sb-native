#!/bin/bash

# Build script for Spring Boot Native application using Docker

set -e

echo "🔨 Building Spring Boot Native application with GraalVM..."

# Build Docker image
docker build -t sb-native:latest .

echo "✅ Build completed successfully!"
echo ""
echo "🚀 To run the application:"
echo "   ./run.sh"
echo ""
echo "Or use Docker Compose:"
echo "   docker-compose up"