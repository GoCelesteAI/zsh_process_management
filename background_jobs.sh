#!/bin/zsh
# Background Jobs

# Enable job control in scripts
setopt MONITOR

echo "=== Starting Background Jobs ==="
sleep 30 &
echo "Job 1 started (PID: $!)"
sleep 40 &
echo "Job 2 started (PID: $!)"
sleep 50 &
echo "Job 3 started (PID: $!)"

echo ""
echo "=== List All Jobs ==="
jobs

echo ""
echo "=== Detailed Job Info ==="
jobs -l

echo ""
echo "=== Wait for a Job ==="
sleep 2 &
wait_pid=$!
echo "Waiting for PID $wait_pid..."
wait $wait_pid
echo "Job finished with status: $?"

echo ""
echo "=== Kill by Job Number ==="
kill %1 %2 %3 2>/dev/null
echo "All background jobs stopped"
