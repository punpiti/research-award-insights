#!/usr/bin/env bash

set -euo pipefail

URL="https://punpiti.github.io/research-award-insights/"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [[ ! -f "${SCRIPT_DIR}/index.html" ]]; then
  echo "error: missing ${SCRIPT_DIR}/index.html" >&2
  exit 1
fi

echo "Project: research-award-insights"
echo "Local site directory: ${SCRIPT_DIR}"
echo "Expected live URL: ${URL}"
echo

if git -C "${SCRIPT_DIR}" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "Git checkout:"
  echo "  root: $(git -C "${SCRIPT_DIR}" rev-parse --show-toplevel)"
  echo "  branch: $(git -C "${SCRIPT_DIR}" branch --show-current)"
  echo "  status: $(git -C "${SCRIPT_DIR}" status --short | wc -l) changed file(s)"
  echo
fi

if ! command -v curl >/dev/null 2>&1; then
  echo "error: curl is required to check the live page" >&2
  exit 1
fi

curl -I -sS "${URL}"
