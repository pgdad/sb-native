#!/bin/bash
# organize-metadata.sh
LIBRARY_NAME="com.example.sbnative"
VERSION="1.0.0"
REPO_DIR="metadataRepository"

mkdir -p "${REPO_DIR}/metadata/${LIBRARY_NAME}/${VERSION}"
cp META-INF/native-image/*.json "${REPO_DIR}/metadata/${LIBRARY_NAME}/${VERSION}/"

# Generate index.json
cat > "${REPO_DIR}/index.json" << EOF
{
  "metadata": {
    "${LIBRARY_NAME}": {
      "${VERSION}": {
        "directory": "metadata/${LIBRARY_NAME}/${VERSION}"
      }
    }
  }
}
EOF
