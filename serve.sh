#!/usr/bin/env bash
# Start the ZXKAI PHP dev server on port 4000.
# Idempotent: if something is already serving on the port (e.g. a systemd
# unit), keep this process alive instead of failing with EADDRINUSE.
set -u
cd "$(dirname "$0")"

PORT="${PORT:-4000}"

if curl -fsS -o /dev/null --max-time 2 "http://127.0.0.1:${PORT}/login.php" 2>/dev/null; then
    exec tail -f /dev/null
fi

exec php -S "0.0.0.0:${PORT}" router.php
