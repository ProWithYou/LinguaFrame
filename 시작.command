#!/bin/sh
set -eu
VERSION_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
OUTPUTS_DIR="$(dirname -- "$VERSION_DIR")"
PORT=8767
URL="http://localhost:${PORT}/v0.0.24/index.html"
if curl -fsS "$URL" >/dev/null 2>&1; then
  open "$URL"
  exit 0
fi
cd "$OUTPUTS_DIR"
(sleep 1; open "$URL") >/dev/null 2>&1 &
exec python3 -m http.server "$PORT" --directory "$OUTPUTS_DIR"
