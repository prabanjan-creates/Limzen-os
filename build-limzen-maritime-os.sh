#!/usr/bin/env bash
set -euo pipefail

# Limzen Maritime OS — Local Linux Customizer & ISO Builder
# Brand: Limzen Exports Private Limited (Prabanjan Palani)

WORK_DIR="${1:-$PWD/limzen-maritime-os-work}"
mkdir -p "$WORK_DIR"
cd "$WORK_DIR"

echo "[1/3] Installing /usr/local/bin/limzen-ctl shipboard utility..."
sudo tee /usr/local/bin/limzen-ctl > /dev/null << 'EOF'
#!/usr/bin/env bash
set -euo pipefail

cmd="${1:-status}"
case "$cmd" in
  status)
    echo "=========================================="
    echo " LIMZEN MARITIME OS // SYSTEM TELEMETRY"
    echo "=========================================="
    echo "Host     : $(hostname)"
    echo "OS       : $(. /etc/os-release && echo "${PRETTY_NAME:-Linux}")"
    echo "Kernel   : $(uname -r)"
    echo "Load     : $(cat /proc/loadavg)"
    echo "Memory   : $(free -h | awk '/^Mem:/{print $3" / "$2}')"
    echo "Storage  : $(df -h / | awk 'NR==2{print $3" / "$2" ("$5")"}')"
    ;;
  interfaces)
    ip -br addr
    ;;
  watch-log)
    LOG_FILE="${2:-/var/log/syslog}"
    echo "Tailing $LOG_FILE (Ctrl+C to stop)..."
    tail -n 40 -f "$LOG_FILE" 2>/dev/null || journalctl -n 40 -f
    ;;
  *)
    echo "limzen-ctl commands:"
    echo "  status       Show CPU/RAM/disk/kernel status"
    echo "  interfaces   Show network/serial/LAN interfaces"
    echo "  watch-log    Stream system logs"
    ;;
esac
EOF
sudo chmod +x /usr/local/bin/limzen-ctl

echo "[2/3] Writing Limzen Maritime OS banner to /etc/motd..."
sudo tee /etc/motd > /dev/null << 'EOF'
+-------------------------------------------------------------------+
|  LIMZEN MARITIME OS — Shipboard Linux Environment                 |
|  Limzen Exports Private Limited | Prabanjan Palani                |
|  Tools: limzen-ctl | Port Links: ai.limzen.in / walkie.limzen.in   |
+-------------------------------------------------------------------+
EOF

echo "[3/3] Done. Run 'limzen-ctl status' anytime to verify."
