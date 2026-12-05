#!/bin/bash
# Simple Linux system health report
LOG_FILE="/var/log/system_health.log"

report() {
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

report "===== System information ====="
report "Hostname: $(hostname)"
report "OS: $(. /etc/os-release; echo "$PRETTY_NAME")"
report "Kernel: $(uname -r)"
report "Uptime: $(uptime -p)"

report "===== CPU and memory ====="
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6 | while read line; do report "$line"; done
free -h | while read line; do report "$line"; done

report "===== Disk usage ====="
df -hP | while read line; do
  report "$line"
  usage=$(echo "$line" | awk 'NR > 1 {print $5}' | tr -d '%')
  if [ -n "$usage" ] && [ "$usage" -gt 80 ] 2>/dev/null; then
    report "WARNING: disk usage is above 80%"
  fi
done

report "===== Network ====="
ip -brief address show | while read line; do report "IP: $line"; done
if ping -c 2 google.com >/dev/null 2>&1; then
  report "Ping to google.com: OK"
else
  report "Ping to google.com: failed"
fi

report "===== Services ====="
for service in ssh sshd apache2; do
  status=$(systemctl is-active "$service" 2>/dev/null)
  if [ -z "$status" ]; then status="not installed or inactive"; fi
  report "$service: $status"
done

report "Report saved in $LOG_FILE"
