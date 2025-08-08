# Multi-stage Dockerfile for building Spring Boot Native application with GraalVM

# Stage 1: Build the native executable
FROM ghcr.io/graalvm/native-image:ol9-java21-22.3.0 AS builder

# Install required packages
RUN microdnf update -y && \
    microdnf install -y maven && \
    microdnf clean all

WORKDIR /app

# Copy Maven configuration
COPY pom.xml .
COPY src ./src

# Build the native executable
RUN mvn clean package -Pnative -DskipTests

# Stage 2: Runtime image
FROM gcr.io/distroless/base-debian12:latest

WORKDIR /app

# Copy the native executable from builder stage
COPY --from=builder /app/target/sb-native ./sb-native

# Expose port
EXPOSE 8080

# Run the native executable
CMD ["./sb-native"]