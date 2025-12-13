#!/usr/bin/env bash
set -euo pipefail

# Dev start helper
# Usage: ./scripts/dev_start.sh [--no-frontend-install] [--no-backend-install] [--no-start]
# - --no-frontend-install: skip npm install/ci (still runs build if dist exists)
# - --no-backend-install: skip creating venv / installing backend requirements
# - --no-start: perform build/install steps but do not start the backend server
# - --port PORT: override default backend port (default 8080)

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
FRONTEND_DIR="$REPO_ROOT/frontend"
BACKEND_DIR="$REPO_ROOT/backend"
BACKEND_DIST="$BACKEND_DIR/dist"
BACKEND_REQ="$BACKEND_DIR/requirements.txt"
VENV_DIR="$BACKEND_DIR/.venv"
LOGFILE="$BACKEND_DIR/dev_server.log"
PORT=8080

NO_FRONTEND_INSTALL=0
NO_BACKEND_INSTALL=0
NO_START=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --no-frontend-install) NO_FRONTEND_INSTALL=1; shift ;;
    --no-backend-install) NO_BACKEND_INSTALL=1; shift ;;
    --no-start) NO_START=1; shift ;;
    --port) PORT="$2"; shift 2 ;;
    -h|--help) echo "Usage: $0 [--no-frontend-install] [--no-backend-install] [--no-start] [--port PORT]"; exit 0 ;;
    *) echo "Unknown arg: $1"; echo "Usage: $0 [--no-frontend-install] [--no-backend-install] [--no-start] [--port PORT]"; exit 1 ;;
  esac
done

echo "Repo root: $REPO_ROOT"

# 1) Build frontend (Vite) and copy to backend/dist
if [ ! -d "$FRONTEND_DIR" ]; then
  echo "Frontend directory not found: $FRONTEND_DIR"
  exit 1
fi

cd "$FRONTEND_DIR"

if [ $NO_FRONTEND_INSTALL -eq 0 ]; then
  if [ -f "$FRONTEND_DIR/package-lock.json" ]; then
    echo "Using npm ci"
    npm ci
  else
    echo "Running npm install"
    npm install
  fi
else
  echo "Skipping frontend install (--no-frontend-install)"
fi

# Run build
echo "Running frontend build"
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

# 2) Create venv and install backend requirements
if [ $NO_BACKEND_INSTALL -eq 0 ]; then
  if [ ! -f "$BACKEND_REQ" ]; then
    echo "Backend requirements file not found: $BACKEND_REQ"
  else
    # Create venv if not exists
    if [ ! -d "$VENV_DIR" ]; then
      echo "Creating Python venv at $VENV_DIR"
      python3 -m venv "$VENV_DIR"
    else
      echo "Using existing venv at $VENV_DIR"
    fi

    # Activate and install
    # shellcheck source=/dev/null
    source "$VENV_DIR/bin/activate"
    python -m pip install --upgrade pip
    # Some packages (like psycopg2-binary) may fail to build on certain macOS/Python combinations.
    # For local dev with SQLite we can skip installing psycopg2-binary. Create a temporary
    # requirements file without it and install from that.
    TMP_REQ="$(mktemp /tmp/datamantri_reqs.XXXXXX)"
    grep -vE '^\s*psycopg2-binary\b' "$BACKEND_REQ" > "$TMP_REQ" || true
    echo "Installing backend requirements (filtered) from $TMP_REQ"
    python -m pip install -r "$TMP_REQ"
    rm -f "$TMP_REQ"
    deactivate
  fi
else
  echo "Skipping backend install (--no-backend-install)"
fi

# 3) Start backend server (optional)
if [ $NO_START -eq 0 ]; then
  echo "Starting backend server on port $PORT (SQLite dev settings)"
  # Ensure sqlite path exists
  export DB_TYPE=sqlite
  export SQLITE_PATH="$BACKEND_DIR/instance/dataviz.db"
  mkdir -p "$(dirname "$SQLITE_PATH")"

  # Start the Flask app from app_simple in a background process and log output
  echo "Launching backend (logs -> $LOGFILE)"

  # Build a small runner to avoid running a shell that depends on venv activation
  RUNNER=$(cat <<'PY'
import os, sys
backend_dir = r"%BACKEND_DIR%"
# Ensure the backend directory is on sys.path so `import app_simple` works
sys.path.insert(0, backend_dir)
# Set default DB env vars for dev
os.environ.setdefault('DB_TYPE', 'sqlite')
os.environ.setdefault('SQLITE_PATH', os.path.join(backend_dir, 'instance', 'dataviz.db'))
from app_simple import app
app.run(host='0.0.0.0', port=int(os.environ.get('PORT', str(%PORT%))))
PY
  )
  # Replace placeholder PORT and BACKEND_DIR in runner
  RUNNER=${RUNNER//%PORT%/$PORT}
  RUNNER=${RUNNER//%BACKEND_DIR%/$BACKEND_DIR}

  # Write runner to a temp file and execute with venv python if available
  TMP_PY="$(mktemp /tmp/datamantri_run.XXXXXX).py"
  echo "$RUNNER" > "$TMP_PY"

  if [ -x "$VENV_DIR/bin/python" ]; then
    "$VENV_DIR/bin/python" "$TMP_PY" >> "$LOGFILE" 2>&1 &
  else
    python3 "$TMP_PY" >> "$LOGFILE" 2>&1 &
  fi
  PID=$!
  echo "Backend started (PID $PID). Logs: $LOGFILE"
  echo "To stop: kill $PID"
else
  echo "Finished build/install steps (not starting backend) (--no-start used)"
fi

exit 0
