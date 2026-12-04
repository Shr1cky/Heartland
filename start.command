#!/usr/bin/env bash
# Heartland 2027 app — double-click to run it on a Mac (or run ./start.command on Mac/Linux).
# Installs what the app needs the first time, starts it and opens it in your browser.
# Leave this window open while you use the app; close it (or press Ctrl-C) to stop.
set -euo pipefail
cd "$(dirname "$0")"

PORT="${PORT:-8443}"
URL="http://localhost:$PORT"
PNPM_VERSION="10.34.3"

if ! command -v node >/dev/null 2>&1; then
  echo "Node.js isn't installed. Install the LTS version from https://nodejs.org, then double-click this file again."
  if command -v open >/dev/null 2>&1; then open "https://nodejs.org"; fi
  read -r -p "Press Return to close."
  exit 1
fi

NODE_MAJOR="$(node -p 'process.versions.node.split(".")[0]')"
if [ "$NODE_MAJOR" -lt 20 ]; then
  echo "Node.js $(node -v) is too old. Install the LTS version (22 or newer) from https://nodejs.org."
  read -r -p "Press Return to close."
  exit 1
fi

echo "Installing what the app needs (the first run takes a minute)…"
npx --yes "pnpm@$PNPM_VERSION" install

echo "Starting Heartland at $URL"
# open the browser once the server answers
(
  for _ in $(seq 1 60); do
    if curl -s -o /dev/null "$URL"; then
      if command -v open >/dev/null 2>&1; then open "$URL"; elif command -v xdg-open >/dev/null 2>&1; then xdg-open "$URL"; fi
      exit 0
    fi
    sleep 1
  done
) &

PORT="$PORT" exec npx --yes "pnpm@$PNPM_VERSION" run dev
