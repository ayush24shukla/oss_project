#!/bin/bash
# ============================================================
# Script 4: Log File Analyzer
# Author: Ayush Shukla | Reg No: 24BAI10735
# Course: Open Source Software | OSS Capstone Project
# Description: Reads a log file line by line, counts keyword
#              occurrences, and prints a summary with the last
#              5 matching lines. Accepts log path as argument.
# Usage: ./script4_log_analyzer.sh /var/log/syslog [keyword]
# ============================================================

# --- Accept log file path from command-line argument $1 ---
LOGFILE=${1:-"/var/log/syslog"}   # Default to syslog if not provided

# --- Accept keyword from argument $2, default is 'error' ---
KEYWORD=${2:-"error"}

# --- Counter variable to track matches ---
COUNT=0

# --- Retry counter for empty file check ---
RETRY=0
MAX_RETRY=2

echo "========================================================"
echo "           LOG FILE ANALYZER"
echo "  Student: Ayush Shukla | Reg: 24BAI10735"
echo "========================================================"
echo ""
echo "  Log File : $LOGFILE"
echo "  Keyword  : $KEYWORD"
echo "  Time     : $(date '+%d %B %Y %I:%M %p')"
echo ""

# --- Check if the file exists using -f flag ---
if [ ! -f "$LOGFILE" ]; then
    echo "  [ERROR] File '$LOGFILE' not found."
    echo ""
    echo "  Try one of these common log files:"
    echo "  /var/log/syslog"
    echo "  /var/log/auth.log"
    echo "  /var/log/mysql/error.log"
    exit 1
fi

# --- Do-while style retry loop: retry if file is empty ---
# Bash doesn't have do-while, so we simulate it with while true + break
while true; do

    # Check if file is empty using -s (true if file has size > 0)
    if [ ! -s "$LOGFILE" ]; then
        RETRY=$((RETRY + 1))

        # If we've retried too many times, give up
        if [ $RETRY -gt $MAX_RETRY ]; then
            echo "  [WARNING] File '$LOGFILE' is empty after $MAX_RETRY retries."
            echo "  Exiting."
            exit 0
        fi

        echo "  [INFO] File is empty. Retry $RETRY of $MAX_RETRY..."
        sleep 1   # Wait 1 second before retrying
    else
        # File has content, break out of retry loop
        break
    fi
done

echo "--------------------------------------------------------"
echo "  SCANNING LOG FILE..."
echo "--------------------------------------------------------"
echo ""

# --- While-read loop: read file line by line ---
# IFS= preserves leading/trailing whitespace in each line
# -r flag prevents backslash interpretation
while IFS= read -r LINE; do

    # --- If-then: check if this line contains our keyword (case-insensitive) ---
    # grep -iq: -i = case insensitive, -q = quiet (no output, just exit code)
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))   # Increment counter
    fi

done < "$LOGFILE"   # Feed the file into the while loop

# --- Print summary ---
echo "  [RESULT] Keyword '$KEYWORD' found $COUNT times in:"
echo "  $LOGFILE"
echo ""

# --- Print the last 5 matching lines using grep + tail ---
echo "--------------------------------------------------------"
echo "  LAST 5 LINES MATCHING '$KEYWORD':"
echo "--------------------------------------------------------"

# grep -i: case-insensitive search through file
# tail -5: show only the last 5 results
MATCHES=$(grep -i "$KEYWORD" "$LOGFILE" | tail -5)

if [ -z "$MATCHES" ]; then
    echo "  No matching lines found."
else
    # Print each matching line with indentation
    echo "$MATCHES" | while IFS= read -r MATCH_LINE; do
        echo "  >> $MATCH_LINE"
    done
fi

echo ""
echo "========================================================"
echo "  Scan complete. Total matches: $COUNT"
echo "========================================================"
