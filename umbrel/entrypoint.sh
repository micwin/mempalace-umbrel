#!/bin/bash
set -euo pipefail

PALACE_DIR="${MEMPALACE_HOME:-/data/palace}"
mkdir -p "$PALACE_DIR"

cd /app
exec /opt/venv/bin/python -m mempalace.mcp_server "$@"
