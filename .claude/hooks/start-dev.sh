#!/bin/bash
set -e

# Only run in remote (web) environments.
# When running locally, the developer manages their own dev server.
if [ "$CLAUDE_CODE_REMOTE" != "true" ]; then
  echo "Local environment detected -- skipping automatic dev server setup."
  exit 0
fi

PROJECT_DIR="$CLAUDE_PROJECT_DIR"
cd "$PROJECT_DIR"

# ── Step 1: Install dependencies ──────────────────────────────────
if [ ! -d "node_modules" ] || [ ! -f "node_modules/.package-lock.json" ]; then
  echo "Installing npm dependencies..."
  npm install --prefer-offline 2>&1
  echo "Dependencies installed."
else
  echo "Dependencies already installed -- skipping npm install."
fi

# ── Step 2: Set environment variable fallbacks ────────────────────
# Write fallback env vars so the app doesn't crash without Supabase
# credentials. Real values should be set in Claude Code web
# environment settings. The app handles missing credentials
# gracefully (src/lib/supabase.ts exports null when unconfigured).
if [ -n "$CLAUDE_ENV_FILE" ]; then
  echo 'export VITE_SUPABASE_URL="${VITE_SUPABASE_URL:-}"' >> "$CLAUDE_ENV_FILE"
  echo 'export VITE_SUPABASE_ANON_KEY="${VITE_SUPABASE_ANON_KEY:-}"' >> "$CLAUDE_ENV_FILE"
  echo 'export VITE_TURNSTILE_SITE_KEY="${VITE_TURNSTILE_SITE_KEY:-}"' >> "$CLAUDE_ENV_FILE"
fi

# ── Step 3: Start Vite dev server in the background ───────────────
# Bind to 0.0.0.0 so the server is accessible through Claude Code's
# web environment port forwarding (not just localhost).
echo "Starting Vite dev server on 0.0.0.0:5173..."
nohup npx vite --host 0.0.0.0 --port 5173 --strictPort > /tmp/vite-dev.log 2>&1 &
VITE_PID=$!

# Give the server a moment to start, then verify it is running
sleep 3
if kill -0 "$VITE_PID" 2>/dev/null; then
  echo "Vite dev server started (PID $VITE_PID) on http://0.0.0.0:5173"
else
  echo "WARNING: Vite dev server failed to start. Check /tmp/vite-dev.log" >&2
fi

exit 0
