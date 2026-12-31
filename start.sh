#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

PORT="${PORT:-3000}"
PROJECT_DIR="$(pwd -P)"
DIST_DIR="$PROJECT_DIR/dist"
WEB_DIR="${OPENCODE_WEB_DIR:-/home/runner/work/_temp/omgithub-web}"
RUNNER_TEMP="${RUNNER_TEMP:-/home/runner/work/_temp}"

/usr/bin/time -p mkdir -p "$DIST_DIR"

/usr/bin/time -p cp -f "$PROJECT_DIR/index.html" "$DIST_DIR/index.html"

/usr/bin/time -p mkdir -p "$WEB_DIR"
/usr/bin/time -p python3 - "$WEB_DIR/deployment-output.json" "$PROJECT_DIR" "$DIST_DIR" <<'PY'
import json
import sys

path, project, directory = sys.argv[1:4]
with open(path, "w", encoding="utf-8") as f:
    json.dump({"project": project, "directory": directory}, f, separators=(",", ":"))
PY

cd "$DIST_DIR"
exec /usr/bin/time -p python3 -m http.server "$PORT" --bind 0.0.0.0
