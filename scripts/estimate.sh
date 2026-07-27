#!/usr/bin/env bash
# Enterprise System Design - Capacity Estimation Script
# Usage: ./estimate.sh <daily-active-users> <requests-per-user>

set -euo pipefail

DAU="${1:-}"
RPU="${2:-}"

if [ -z "$DAU" ] || [ -z "$RPU" ]; then
  echo "Usage: $0 <daily-active-users> <requests-per-user>"
  echo "Example: $0 1000000 10"
  exit 1
fi

echo "📊 Capacity Estimation"
echo "======================"
echo ""

TOTAL_REQUESTS=$((DAU * RPU))
RPS=$((TOTAL_REQUESTS / 86400))
PEAK_RPS=$((RPS * 2))

echo "Daily Active Users:    $(printf "%'d" $DAU)"
echo "Requests/User/Day:     $(printf "%'d" $RPU)"
echo "Total Requests/Day:    $(printf "%'d" $TOTAL_REQUESTS)"
echo "Avg Requests/Second:   $(printf "%'d" $RPS)"
echo "Peak Requests/Second:  $(printf "%'d" $PEAK_RPS)"
echo ""

# Storage estimate (assuming 1KB per request)
STORAGE_BYTES=$((TOTAL_REQUESTS * 1024))
STORAGE_GB=$((STORAGE_BYTES / 1073741824))
STORAGE_TB=$((STORAGE_GB / 1024))

echo "Daily Storage:         ${STORAGE_GB}GB"
echo "Monthly Storage:       $((STORAGE_GB * 30))GB"
echo "Yearly Storage:        ${STORAGE_TB}TB"
echo ""

# Bandwidth estimate
BANDWIDTH_MB=$((STORAGE_BYTES / 1048576))
echo "Daily Bandwidth:       ${BANDWIDTH_MB}MB"
echo "Monthly Bandwidth:     $((BANDWIDTH_MB * 30))MB"
