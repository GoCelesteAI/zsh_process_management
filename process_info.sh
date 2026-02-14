#!/bin/zsh
# Process Information

# Current process
echo "=== Current Process ==="
echo "Script PID: $$"
echo "Parent PID: $PPID"

# Start a background process
sleep 60 &
bg_pid=$!
echo ""
echo "=== Background Process ==="
echo "Background PID: $bg_pid"

# View with ps
echo ""
echo "=== ps Output ==="
ps -p $$ -p $bg_pid -o pid,ppid,command

# Find processes by name
echo ""
echo "=== Find by Name ==="
pgrep -l sleep

# System summary
echo ""
echo "=== System Summary ==="
echo "Total processes: $(ps aux | wc -l | tr -d ' ')"
echo "My processes: $(ps -u $(whoami) | wc -l | tr -d ' ')"

# Cleanup
kill $bg_pid 2>/dev/null
