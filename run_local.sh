#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HOST="${HOST:-127.0.0.1}"
PORT="${1:-${PORT:-8000}}"

if [[ "${PORT}" == "-h" || "${PORT}" == "--help" ]]; then
  cat <<'EOF'
Usage:
  bash run_local.sh [port]
  PORT=9000 HOST=0.0.0.0 bash run_local.sh
EOF
  exit 0
fi

if [[ ! "${PORT}" =~ ^[0-9]+$ ]]; then
  echo "error: port must be a number: ${PORT}" >&2
  exit 1
fi

if [[ ! -f "${SCRIPT_DIR}/index.html" ]]; then
  echo "error: missing ${SCRIPT_DIR}/index.html" >&2
  exit 1
fi

if command -v python3 >/dev/null 2>&1; then
  PYTHON_BIN="python3"
elif command -v python >/dev/null 2>&1; then
  PYTHON_BIN="python"
else
  echo "error: python or python3 is required to run the local dev server" >&2
  exit 1
fi

echo "Serving ${SCRIPT_DIR}"
echo "URL: http://${HOST}:${PORT}/"
echo "Press Ctrl+C to stop"

cd "${SCRIPT_DIR}"
exec "${PYTHON_BIN}" -m http.server "${PORT}" --bind "${HOST}"
