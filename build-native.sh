#!/bin/bash

# Build native executable using Docker with GraalVM

set -e

echo "🔨 Building Spring Boot Native application with GraalVM..."
echo "⚠️  Note: This may take 5-15 minutes depending on your system"

# Create Dockerfile.native for native build
cat > Dockerfile.native << 'EOF'
FROM ghcr.io/graalvm/native-image-community:21-ol9 AS build

# Install Maven
RUN microdnf install -y maven

WORKDIR /app
COPY pom.xml .
COPY src ./src

# Build native executable
RUN mvn clean package -Pnative -DskipTests

# Runtime image - Ubuntu minimal with required libs  
FROM ubuntu:24.04

# Install minimal runtime dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    libc6 \
    libz1 \
    && rm -rf /var/lib/apt/lists/*

# Copy the native executable 
WORKDIR /app
COPY --from=build /app/target/sb-native ./sb-native

EXPOSE 8080
CMD ["./sb-native"]
EOF

# Build Docker image with native executable
docker build -f Dockerfile.native -t sb-native-native:latest .

# Clean up
#rm -f Dockerfile.native

echo "✅ Native build completed successfully!"
echo ""
echo "🚀 To run the native application:"
echo "   docker run --rm -p 8080:8080 sb-native-native:latest"
echo ""
echo "📊 Compare startup times:"
echo "   Regular JVM: docker run --rm -p 8080:8080 sb-native:latest"
echo "   Native:      docker run --rm -p 8080:8080 sb-native-native:latest"
