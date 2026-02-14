#!/bin/zsh
# Persistent Processes

echo "=== nohup - Survive Terminal Close ==="
nohup sleep 60 > /dev/null 2>&1 &
nohup_pid=$!
echo "Started with nohup (PID: $nohup_pid)"

echo ""
echo "=== Verify Running ==="
ps -p $nohup_pid -o pid,command

echo ""
echo "=== Redirect Output ==="
nohup echo "Log entry from nohup" > /tmp/nohup_demo.log 2>&1
echo "Output saved to /tmp/nohup_demo.log"
cat /tmp/nohup_demo.log

echo ""
echo "=== killall - Kill by Name ==="
sleep 120 &
sleep 120 &
echo "Started 2 sleep processes"
echo "Before: $(pgrep sleep | wc -l) sleep processes"
killall sleep 2>/dev/null
sleep 1
echo "After:  $(pgrep sleep | wc -l) sleep processes"

echo ""
echo "=== Cleanup ==="
kill $nohup_pid 2>/dev/null
rm -f /tmp/nohup_demo.log nohup.out
echo "All cleaned up"
