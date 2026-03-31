#!/bin/bash
# ============================================================
# Script 1: System Identity Report
# Author: Ayush Shukla | Reg No: 24BAI10735
# Course: Open Source Software | OSS Capstone Project
# Description: Displays a welcome screen with system info
#              and open-source license of the OS.
# ============================================================

# --- Student & Project Variables ---
STUDENT_NAME="Ayush Shukla"
REG_NO="24BAI10735"
SOFTWARE_CHOICE="MySQL"

# --- Gather System Information using command substitution ---
KERNEL=$(uname -r)                            # Linux kernel version
DISTRO=$(lsb_release -d 2>/dev/null | cut -f2 || cat /etc/os-release | grep PRETTY_NAME | cut -d= -f2 | tr -d '"')
USER_NAME=$(whoami)                           # Current logged-in user
HOME_DIR=$HOME                                # Home directory of current user
UPTIME=$(uptime -p)                           # Human-readable uptime
DATETIME=$(date '+%d %B %Y, %I:%M %p')       # Formatted date and time
HOSTNAME=$(hostname)                          # Machine hostname

# --- OS License Detection ---
# Ubuntu/Debian is based on Linux which is licensed under GPL v2
OS_LICENSE="GNU General Public License v2 (GPL v2)"

# --- Display the System Identity Report ---
echo "========================================================"
echo "        OPEN SOURCE AUDIT — SYSTEM IDENTITY REPORT     "
echo "========================================================"
echo ""
echo "  Student  : $STUDENT_NAME"
echo "  Reg No   : $REG_NO"
echo "  Software : $SOFTWARE_CHOICE"
echo ""
echo "--------------------------------------------------------"
echo "  SYSTEM INFORMATION"
echo "--------------------------------------------------------"
echo "  Hostname       : $HOSTNAME"
echo "  Distribution   : $DISTRO"
echo "  Kernel Version : $KERNEL"
echo "  Logged-in User : $USER_NAME"
echo "  Home Directory : $HOME_DIR"
echo "  System Uptime  : $UPTIME"
echo "  Date & Time    : $DATETIME"
echo ""
echo "--------------------------------------------------------"
echo "  LICENSE INFORMATION"
echo "--------------------------------------------------------"
echo "  The Linux OS kernel is covered under:"
echo "  $OS_LICENSE"
echo ""
echo "  This means users are free to:"
echo "  [1] Run the software for any purpose"
echo "  [2] Study and modify the source code"
echo "  [3] Distribute copies freely"
echo "  [4] Distribute modified versions"
echo "========================================================"
echo ""
