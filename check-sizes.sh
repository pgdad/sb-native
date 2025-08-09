#!/bin/bash

echo "=== Spring Boot Application Executable Sizes ==="
echo ""

echo "📁 PROJECT DIRECTORY:"
echo "$(pwd)"
echo ""

echo "☕ JVM EXECUTABLES:"
if [ -f "target/sb-native-0.0.1-SNAPSHOT.jar" ]; then
    echo "  Fat JAR:      $(ls -lah target/sb-native-0.0.1-SNAPSHOT.jar | awk '{print $5}')"
    echo "  Original JAR: $(ls -lah target/sb-native-0.0.1-SNAPSHOT.jar.original | awk '{print $5}')"
else
    echo "  ❌ JVM JAR not found - run: ./build.sh"
fi
echo ""

echo "⚡ NATIVE EXECUTABLE:"
if [ -f "target/sb-native" ]; then
    echo "  Native Binary: $(ls -lah target/sb-native | awk '{print $5}')"
    echo "  Native is executable: $(test -x target/sb-native && echo '✅ Yes' || echo '❌ No')"
else
    echo "  ❌ Native binary not found - run: ./build-native.sh"
fi
echo ""

echo "🐳 DOCKER IMAGES:"
docker images | grep sb-native | while read line; do
    echo "  $line"
done
echo ""

echo "📊 DETAILED BREAKDOWN:"
echo "  JVM JAR breakdown:"
if [ -f "target/sb-native-0.0.1-SNAPSHOT.jar" ]; then
    unzip -l target/sb-native-0.0.1-SNAPSHOT.jar | tail -1
fi
echo ""

echo "💾 TARGET DIRECTORY:"
if [ -d "target" ]; then
    ls -lah target/ | grep -E '\.(jar|exe)$|sb-native$'
else
    echo "  ❌ Target directory not found"
fi