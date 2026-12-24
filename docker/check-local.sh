#!/bin/sh
# Run after npm run docker:up. Check again after the services' 30s health interval.
set -eu
for delay in 0 32; do
  sleep "$delay"
  for port in 3000 3001; do
    curl --fail --silent --show-error --max-time 10 --output /dev/null \
      --write-out "$port /health HTTP %{http_code}\\n" "http://127.0.0.1:$port/health"
  done
done
