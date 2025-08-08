# Spring Boot Native Application

A Spring Boot web application compiled to a native executable using GraalVM, containerized with Docker for easy deployment without requiring local GraalVM installation.

## Quick Start

1. **Build the application (regular JVM version):**
   ```bash
   ./build.sh
   ```

2. **Run the application:**
   ```bash
   ./run.sh
   ```
   
   If port 8080 is busy, run manually: `docker run --rm -p 8081:8080 sb-native:latest`

3. **Test the endpoints:**
   ```bash
   # Modify test-endpoints.sh to use port 8081 if needed
   curl http://localhost:8080/
   curl http://localhost:8080/hello/World
   curl http://localhost:8080/health
   ```

## Native Build (Optional)

For a native executable with faster startup and lower memory usage:

```bash
./build-native.sh
```

**Note:** Native build takes 5-15 minutes but produces a much faster application.

## Alternative: Docker Compose

```bash
docker-compose up --build
```

## Endpoints

- **Home**: http://localhost:8080/
- **Greeting**: http://localhost:8080/hello/YourName  
- **Health**: http://localhost:8080/health

## Benefits of Native Compilation

- **Fast startup**: ~50-100ms vs 2-3 seconds for JVM
- **Low memory usage**: ~20-50MB vs 200-500MB for JVM  
- **No warm-up time**: Peak performance immediately
- **Smaller container**: Distroless base image

## Requirements

- Docker Desktop
- No local Java/GraalVM installation needed

## Build Process

The Docker build uses a multi-stage approach:
1. **Builder stage**: GraalVM container compiles Java to native executable
2. **Runtime stage**: Distroless container runs the native binary

Total build time: 2-5 minutes (first build may take longer due to Docker image pulls)