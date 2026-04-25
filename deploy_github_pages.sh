#!/usr/bin/env bash

set -euo pipefail

URL="https://punpiti.github.io/research-award-insights/"
EXPECTED_REMOTE="punpiti/research-award-insights"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PUSH=0

usage() {
  cat <<'EOF'
Usage:
  bash deploy_github_pages.sh
  bash deploy_github_pages.sh --push

Checks this standalone GitHub Pages site. With --push, pushes the current
branch after confirming the directory is a git checkout with no uncommitted
changes.
EOF
}

case "${1:-}" in
  "")
    ;;
  --push)
    PUSH=1
    ;;
  -h|--help)
    usage
    exit 0
    ;;
  *)
    echo "error: unknown option: ${1}" >&2
    usage >&2
    exit 1
    ;;
esac

if [[ ! -f "${SCRIPT_DIR}/index.html" ]]; then
  echo "error: missing ${SCRIPT_DIR}/index.html" >&2
  exit 1
fi

echo "Project: research-award-insights"
echo "Local site directory: ${SCRIPT_DIR}"
echo "Expected live URL: ${URL}"
echo

if ! git -C "${SCRIPT_DIR}" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "error: ${SCRIPT_DIR} is not a standalone git checkout" >&2
  echo "clone or initialize the ${EXPECTED_REMOTE} repo here before deploying" >&2
  exit 1
fi

GIT_ROOT="$(git -C "${SCRIPT_DIR}" rev-parse --show-toplevel)"
BRANCH="$(git -C "${SCRIPT_DIR}" branch --show-current)"
REMOTE_URL="$(git -C "${SCRIPT_DIR}" remote get-url origin 2>/dev/null || true)"
STATUS="$(git -C "${SCRIPT_DIR}" status --short)"

echo "Git checkout:"
echo "  root: ${GIT_ROOT}"
echo "  branch: ${BRANCH:-unknown}"
echo "  origin: ${REMOTE_URL:-missing}"
echo "  changed files: $(printf '%s' "${STATUS}" | sed '/^$/d' | wc -l)"
echo

if [[ "${GIT_ROOT}" != "${SCRIPT_DIR}" ]]; then
  echo "error: git root should be this project directory, not ${GIT_ROOT}" >&2
  exit 1
fi

if [[ "${REMOTE_URL}" != *"${EXPECTED_REMOTE}"* ]]; then
  echo "error: origin does not look like ${EXPECTED_REMOTE}" >&2
  exit 1
fi

if [[ -n "${STATUS}" ]]; then
  echo "error: commit or stash changes before deploy" >&2
  git -C "${SCRIPT_DIR}" status --short >&2
  exit 1
fi

if command -v curl >/dev/null 2>&1; then
  curl -I -sS "${URL}"
else
  echo "warning: curl is not available; skipped live URL check" >&2
fi

if [[ "${PUSH}" -eq 1 ]]; then
  git -C "${SCRIPT_DIR}" push origin "${BRANCH}"
fi
