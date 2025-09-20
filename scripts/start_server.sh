#!/bin/bash
# Start a simple HTTP server to serve the fake site.
# Usage: sudo ./scripts/start_server.sh
REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$REPO_ROOT/fake-site" || exit 1
# try port 80, fall back to 8000 if unavailable
if [ "$(id -u)" -ne 0 ]; then
  echo "Warning: running server without root may restrict binding to port 80. Consider using sudo."
fi
python3 -m http.server 80 || python3 -m http.server 8000
