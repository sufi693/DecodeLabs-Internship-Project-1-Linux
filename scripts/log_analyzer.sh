#!/bin/bash
# ============================================
# Log Analyzer Script
# DecodeLabs Internship - Project 1
# Demonstrates: grep, awk, sort, pipes
# ============================================

LOG_FILE="../practice/sample_data.txt"

echo "===== Log Analyzer ====="
echo ""

# Check if log file exists
if [ ! -f "$LOG_FILE" ]; then
    echo "Creating sample log file..."
    cat > "$LOG_FILE" << 'EOF'
2026-06-20 08:15:01 INFO  Server started on port 3000
2026-06-20 08:15:02 INFO  Database connected successfully
2026-06-20 08:20:15 WARN  High memory usage detected: 85%
2026-06-20 08:25:30 ERROR Connection timeout to external API
2026-06-20 08:30:00 INFO  Health check passed
2026-06-20 09:00:01 INFO  User login: admin@decodelabs.tech
2026-06-20 09:05:22 ERROR Database query failed: timeout
2026-06-20 09:10:45 WARN  Disk usage above 80%
2026-06-20 09:15:00 INFO  Backup completed successfully
2026-06-20 09:20:33 ERROR Failed to send email notification
2026-06-20 09:30:00 INFO  Health check passed
2026-06-20 10:00:00 INFO  Scheduled task: cleanup temp files
2026-06-20 10:05:11 WARN  SSL certificate expires in 7 days
2026-06-20 10:15:00 INFO  Health check passed
2026-06-20 10:30:22 ERROR Service unreachable: payment-gateway
EOF
    echo "Sample log created."
    echo ""
fi

# 1. Count total log entries
echo "[1] Total log entries:"
wc -l < "$LOG_FILE"
echo ""

# 2. Find all ERROR entries
echo "[2] ERROR entries:"
grep "ERROR" "$LOG_FILE"
echo ""

# 3. Find all WARNING entries
echo "[3] WARNING entries:"
grep "WARN" "$LOG_FILE"
echo ""

# 4. Count by log level
echo "[4] Count by log level:"
echo "  INFO:  $(grep -c 'INFO' "$LOG_FILE")"
echo "  WARN:  $(grep -c 'WARN' "$LOG_FILE")"
echo "  ERROR: $(grep -c 'ERROR' "$LOG_FILE")"
echo ""

# 5. Extract timestamps of errors
echo "[5] Error timestamps:"
grep "ERROR" "$LOG_FILE" | awk '{print $1, $2}'
echo ""

# 6. Sort entries by log level
echo "[6] Entries sorted by level:"
sort -k3 "$LOG_FILE" | head -5
echo ""

# 7. Unique log levels
echo "[7] Unique log levels found:"
awk '{print $3}' "$LOG_FILE" | sort | uniq
echo ""

echo "===== Analysis Complete ====="
