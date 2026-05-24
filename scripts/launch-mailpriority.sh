#!/bin/bash

PROJECT_DIR="/Users/shep/Documents/GitHub/projects/projects"
PROJECT_PROFILE="$HOME/.zprofile"
LOGFILE="/tmp/mailpriority-launch.log"

if [ -f "$PROJECT_PROFILE" ]; then
  source "$PROJECT_PROFILE"
fi

exec > "$LOGFILE" 2>&1

echo "--- launch-mailpriority.sh start ---"
echo "DATE: $(date)"
echo "PWD: $(pwd)"
echo "PROJECT_DIR: $PROJECT_DIR"
echo "BASH: $BASH"
echo "PATH: $PATH"

echo "Changing into project dir"
cd "$PROJECT_DIR" || exit 1

echo "Project dir now: $(pwd)"

echo "Checking backend"
if ! lsof -i :5000 >/dev/null 2>&1; then
  echo "Starting backend"
  source venv/bin/activate
  nohup python3 backend/app.py > /tmp/mailpriority-backend.log 2>&1 &
  BACKEND_PID=$!
  sleep 3
  echo "Backend pid: $BACKEND_PID"
else
  echo "Backend already running"
fi

echo "Checking npm"
if ! command -v npm >/dev/null 2>&1; then
  echo "ERROR: npm not found in PATH"
  exit 1
fi

echo "Ensuring Electron main build exists"
if [ ! -f "$PROJECT_DIR/dist/main.js" ]; then
  echo "Compiling Electron main process"
  npm run electron-compile
  if [ $? -ne 0 ]; then
    echo "ERROR: Electron compile failed"
    exit 1
  fi
fi

echo "Running npm start"
exec npm start
