#!/usr/bin/env bash
set -euo pipefail

# Build frontend (Vite) and copy production build to backend/dist
# Usage: ./scripts/build_frontend_and_copy.sh

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
FRONTEND_DIR="$REPO_ROOT/frontend"
BACKEND_DIST="$REPO_ROOT/backend/dist"

echo "Working from repo root: $REPO_ROOT"

if [ ! -d "$FRONTEND_DIR" ]; then
  echo "Frontend directory not found: $FRONTEND_DIR"
  exit 1
fi

cd "$FRONTEND_DIR"

# Install dependencies (prefer npm ci when lockfile exists for reproducibility)
if [ -f "$FRONTEND_DIR/package-lock.json" ]; then
  echo "Using npm ci (package-lock.json found)"
  npm ci
else
  echo "Running npm install"
  npm install
fi

# Build production bundle
echo "Running frontend build: npm run build"
npm run build

BUILD_DIR="$FRONTEND_DIR/dist"
if [ ! -d "$BUILD_DIR" ]; then
  echo "Build failed: $BUILD_DIR not found"
  exit 1
fi

# Ensure backend dist exists and copy files
rm -rf "$BACKEND_DIST"
mkdir -p "$BACKEND_DIST"

if command -v rsync >/dev/null 2>&1; then
  echo "Copying build output with rsync"
  rsync -av --delete "$BUILD_DIR/" "$BACKEND_DIST/"
else
  echo "rsync not found, using cp -a"
  cp -a "$BUILD_DIR/." "$BACKEND_DIST/"
fi

echo "Frontend build copied to: $BACKEND_DIST"
ls -la "$BACKEND_DIST" | sed -n '1,200p'

echo "Done."

