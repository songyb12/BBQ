#!/bin/bash
set -euo pipefail

# Only run in remote (Claude Code on the web) environment
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$(pwd)}"

# Install Python dependencies if requirements.txt exists
if [ -f "$PROJECT_DIR/requirements.txt" ]; then
  pip install -r "$PROJECT_DIR/requirements.txt"
fi

# Install Python project if pyproject.toml exists
if [ -f "$PROJECT_DIR/pyproject.toml" ]; then
  pip install -e "$PROJECT_DIR"
fi

# Install Node.js dependencies if package.json exists
if [ -f "$PROJECT_DIR/package.json" ]; then
  cd "$PROJECT_DIR"
  npm install
fi

# Install Go dependencies if go.mod exists
if [ -f "$PROJECT_DIR/go.mod" ]; then
  cd "$PROJECT_DIR"
  go mod download
fi

# Install Rust dependencies if Cargo.toml exists
if [ -f "$PROJECT_DIR/Cargo.toml" ]; then
  cd "$PROJECT_DIR"
  cargo fetch
fi

# Install Ruby dependencies if Gemfile exists
if [ -f "$PROJECT_DIR/Gemfile" ]; then
  cd "$PROJECT_DIR"
  bundle install
fi

echo "Session start hook completed successfully."
