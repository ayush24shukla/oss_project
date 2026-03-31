#!/bin/bash
# ============================================================
# Script 3: Disk and Permission Auditor
# Author: Ayush Shukla | Reg No: 24BAI10735
# Course: Open Source Software | OSS Capstone Project
# Description: Loops through important system directories
#              and reports permissions, owner, and disk usage.
#              Also checks MySQL-specific config directories.
# ============================================================

# --- List of standard system directories to audit ---
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/var" "/usr")

# --- MySQL specific directories to check ---
MYSQL_DIRS=("/etc/mysql" "/var/lib/mysql" "/var/log/mysql" "/run/mysqld")

echo "========================================================"
echo "         DISK AND PERMISSION AUDITOR"
echo "  Student: Ayush Shukla | Reg: 24BAI10735"
echo "========================================================"
echo ""
echo "  Date: $(date '+%d %B %Y %I:%M %p')"
echo ""
echo "--------------------------------------------------------"
echo "  SYSTEM DIRECTORY AUDIT"
echo "--------------------------------------------------------"
printf "  %-20s %-15s %-10s %-10s\n" "Directory" "Permissions" "Owner" "Size"
echo "  ------------------------------------------------------------"

# --- For loop: iterate over each directory in the DIRS array ---
for DIR in "${DIRS[@]}"; do

    # Check if the directory exists using -d flag
    if [ -d "$DIR" ]; then

        # Extract permissions, owner, group using ls -ld and awk
        # awk '{print $1}' gets the permission string (e.g., drwxr-xr-x)
        PERMS=$(ls -ld "$DIR" | awk '{print $1}')

        # awk '{print $3}' gets the owner username
        OWNER=$(ls -ld "$DIR" | awk '{print $3}')

        # du -sh gets human-readable size; cut -f1 extracts just the size number
        # 2>/dev/null suppresses permission denied errors
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)

        printf "  %-20s %-15s %-10s %-10s\n" "$DIR" "$PERMS" "$OWNER" "${SIZE:-N/A}"
    else
        # Directory does not exist on this system
        printf "  %-20s %s\n" "$DIR" "[NOT FOUND]"
    fi
done

echo ""
echo "--------------------------------------------------------"
echo "  MYSQL SPECIFIC DIRECTORY AUDIT"
echo "--------------------------------------------------------"
printf "  %-25s %-15s %-10s\n" "MySQL Directory" "Permissions" "Owner"
echo "  --------------------------------------------------"

# --- Second for loop: check MySQL-specific directories ---
for DIR in "${MYSQL_DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        PERMS=$(ls -ld "$DIR" | awk '{print $1}')
        OWNER=$(ls -ld "$DIR" | awk '{print $3}')
        GROUP=$(ls -ld "$DIR" | awk '{print $4}')
        printf "  %-25s %-15s %-10s\n" "$DIR" "$PERMS" "$OWNER:$GROUP"
    else
        printf "  %-25s %s\n" "$DIR" "[NOT FOUND — MySQL may not be installed]"
    fi
done

echo ""
echo "--------------------------------------------------------"
echo "  SECURITY NOTE"
echo "--------------------------------------------------------"
echo "  MySQL runs under the 'mysql' user and group — NOT root."
echo "  This is a security best practice called 'least privilege'."
echo "  If MySQL were compromised, an attacker would only have"
echo "  access to the mysql user's permissions, not the full system."
echo ""
echo "========================================================"
