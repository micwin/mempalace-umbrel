#!/bin/bash
set -euo pipefail

PALACE_DIR="${MEMPALACE_HOME:-/data/palace}"
mkdir -p "$PALACE_DIR"

cd /app
exec socat TCP-LISTEN:${MEMPALACE_PORT:-5005},reuseaddr,fork EXEC:"/opt/venv/bin/python -m mempalace.mcp_server",pty,raw,echo=0
