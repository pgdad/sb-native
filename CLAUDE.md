# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Spring Boot web application compiled to native executable using GraalVM. Uses Docker for containerized build and deployment without requiring local GraalVM installation.

## Build and Run Commands

- `./build.sh` - Build native Docker image using GraalVM
- `./run.sh` - Run the native application container
- `docker-compose up` - Build and run with docker-compose
- `./test-endpoints.sh` - Test application endpoints

## Development Setup

Prerequisites:
- Docker Desktop installed and running
- No local Java/GraalVM installation required

## Architecture

- **Main Application**: `src/main/java/com/example/sbnative/SbNativeApplication.java`
- **REST Controller**: `src/main/java/com/example/sbnative/controller/HelloController.java`
- **Build Configuration**: `pom.xml` with GraalVM native plugin
- **Docker Build**: Multi-stage Dockerfile with GraalVM native-image compiler

## Available Endpoints

- `GET /` - Home endpoint with runtime information
- `GET /hello/{name}` - Personalized greeting
- `GET /health` - Health check endpoint

## Native Compilation

Application compiles to native executable using:
- GraalVM native-image compiler in Docker
- Spring Boot 3.2.0 with native support
- Java 21 base image
- Distroless runtime image for minimal attack surface

Build time: ~2-5 minutes depending on system
Runtime: Fast startup (<100ms) and low memory usage