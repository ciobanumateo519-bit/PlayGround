#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

: "${CAPTURE_URL:?Set CAPTURE_URL}" 
: "${CAPTURE_DIR:?Set CAPTURE_DIR}"

export CAPTURE_URL CAPTURE_DIR
export CAPTURE_READY_SELECTOR="#mainmenu"
export CAPTURE_STRICT="1"

/usr/bin/time -p mkdir -p "$CAPTURE_DIR"

exec /usr/bin/time -p node "${RUNTIME_DIR:?}/scripts/default-capture.mjs"
