#!/bin/zsh
# Signal Handling with trap

# Cleanup function
cleanup() {
  echo ""
  echo "Cleaning up temp files..."
  rm -f /tmp/demo_$$
  echo "Done! Exiting gracefully."
}

# Set traps
trap cleanup EXIT
trap 'echo "Caught SIGINT! Use kill to stop me."' INT
trap 'echo "Terminal hangup detected"' HUP

# Create temp file
echo "data" > /tmp/demo_$$

echo "=== Trap Demo ==="
echo "PID: $$"
echo "Temp file: /tmp/demo_$$"
echo "Traps set for EXIT, INT, HUP"

echo ""
echo "=== Common Signals ==="
echo "1  SIGHUP  - Terminal closed"
echo "2  SIGINT  - Ctrl+C interrupt"
echo "9  SIGKILL - Force kill (cannot trap)"
echo "15 SIGTERM - Graceful shutdown (default)"

echo ""
echo "=== Exit triggers cleanup ==="
