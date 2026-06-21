#!/bin/bash
# ============================================
# System Information Script
# DecodeLabs Internship - Project 1
# ============================================

echo "========================================"
echo "       SYSTEM INFORMATION REPORT        "
echo "========================================"
echo ""

# OS Information
echo "--- Operating System ---"
uname -a
echo ""

# Hostname
echo "--- Hostname ---"
hostname
echo ""

# Current User
echo "--- Current User ---"
whoami
echo ""

# Uptime
echo "--- System Uptime ---"
uptime
echo ""

# Memory Usage
echo "--- Memory Usage ---"
free -h
echo ""

# Disk Usage
echo "--- Disk Usage ---"
df -h | head -10
echo ""

# CPU Info
echo "--- CPU Information ---"
nproc
echo "CPU cores available"
echo ""

# Running Processes (top 5 by memory)
echo "--- Top 5 Processes (by memory) ---"
ps aux --sort=-%mem | head -6
echo ""

# Network Interfaces
echo "--- Network Interfaces ---"
ip addr show 2>/dev/null || ifconfig 2>/dev/null
echo ""

# Currently Logged In Users
echo "--- Logged In Users ---"
who
echo ""

echo "========================================"
echo "         Report Generated: $(date)      "
echo "========================================"
