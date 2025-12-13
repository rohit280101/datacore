#!/usr/bin/env bash
set -euo pipefail

# Dev stop helper
# Usage: ./scripts/dev_stop.sh [--port PORT] [--force]
# - --port PORT: port the backend is listening on (default 8080)
# - --force: don't prompt, kill immediately

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
BACKEND_DIR="$REPO_ROOT/backend"
LOGFILE="$BACKEND_DIR/dev_server.log"
PORT=8080
FORCE=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --port) PORT="$2"; shift 2 ;;
    --force) FORCE=1; shift ;;
    -h|--help) echo "Usage: $0 [--port PORT] [--force]"; exit 0 ;;
    *) echo "Unknown arg: $1"; echo "Usage: $0 [--port PORT] [--force]"; exit 1 ;;
  esac
done

echo "Stopping backend on port $PORT..."

# 1) Try to find process listening on the port
PIDS="$(lsof -iTCP:${PORT} -sTCP:LISTEN -t 2>/dev/null || true)"
if [ -n "$PIDS" ]; then
  echo "Found process(es) listening on :$PORT -> $PIDS"
  if [ "$FORCE" -eq 1 ]; then
    kill $PIDS || true
    echo "Sent SIGTERM to $PIDS"
  else
    echo "Killing $PIDS"
    kill $PIDS || true
  fi
  exit 0
fi

# 2) Try to find runner-style processes used by dev_start (tmp files named datamantri_run)
PIDS="$(pgrep -f datamantri_run || true)"
if [ -n "$PIDS" ]; then
  echo "Found runner processes -> $PIDS"
  kill $PIDS || true
  echo "Killed runner processes"
  # cleanup temp files
  rm -f /tmp/datamantri_run.* || true
  exit 0
fi

# 3) Fallback: try to find python processes running app_simple
PIDS="$(pgrep -f "app_simple" || true)"
if [ -n "$PIDS" ]; then
  echo "Found app_simple processes -> $PIDS"
  kill $PIDS || true
  echo "Killed app_simple processes"
  exit 0
fi

# 4) Nothing found
echo "No backend process found listening on :$PORT and no runner processes detected."
# Show recent log lines for debugging
if [ -f "$LOGFILE" ]; then
  echo "Last 50 lines of $LOGFILE:"
  tail -n 50 "$LOGFILE" || true
fi

exit 0

