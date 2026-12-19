#!/usr/bin/env bash
set -euo pipefail
if ! command -v java >/dev/null 2>&1; then
  echo "JDK 21 is required."
  exit 1
fi
if ! command -v gradle >/dev/null 2>&1; then
  echo "Gradle 8.12+ was not found. Install Gradle, then run this script again."
  exit 1
fi
java -version
gradle --no-daemon build
echo "Build complete. JAR is in build/libs/"
