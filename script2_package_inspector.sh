#!/bin/bash
# ============================================================
# Script 2: FOSS Package Inspector
# Author: Ayush Shukla | Reg No: 24BAI10735
# Course: Open Source Software | OSS Capstone Project
# Description: Checks if a FOSS package is installed,
#              shows version/license, and prints a philosophy
#              note using a case statement.
# ============================================================

# --- Package to inspect (our chosen software) ---
PACKAGE="mysql-server"          # Primary package name for apt
PACKAGE_ALT="mysql"             # Alternate short name for display

echo "========================================================"
echo "         FOSS PACKAGE INSPECTOR"
echo "  Student: Ayush Shukla | Reg: 24BAI10735"
echo "========================================================"
echo ""

# --- Check if MySQL is installed using dpkg (Debian/Ubuntu) ---
# dpkg -l lists installed packages; grep searches for our package
# &>/dev/null suppresses output so we only use the exit code
if dpkg -l | grep -q "mysql" &>/dev/null; then
    echo "  [✔] MySQL is INSTALLED on this system."
    echo ""

    # --- Display version information using mysql command ---
    if command -v mysql &>/dev/null; then
        VERSION=$(mysql --version 2>/dev/null)
        echo "  Version Info : $VERSION"
    fi

    # --- Show package details using dpkg ---
    echo ""
    echo "  Package details from dpkg:"
    dpkg -l | grep mysql | awk '{print "  Name:", $2, "| Version:", $3, "| Status:", $1}'

else
    echo "  [✘] MySQL is NOT installed on this system."
    echo ""
    echo "  To install MySQL on Ubuntu/Debian, run:"
    echo "  sudo apt update && sudo apt install mysql-server"
    echo ""
    echo "  To install on Fedora/RHEL, run:"
    echo "  sudo dnf install mysql-server"
fi

echo ""
echo "--------------------------------------------------------"
echo "  OPEN SOURCE PHILOSOPHY NOTES"
echo "--------------------------------------------------------"
echo ""

# --- Case statement: print philosophy note based on package name ---
# This demonstrates the 'case' construct in bash scripting
case $PACKAGE_ALT in
    mysql)
        echo "  MySQL: One of the world's most popular open-source"
        echo "  databases. Originally released in 1995 under GPL."
        echo "  Its dual-licensing model (GPL + Commercial) makes it"
        echo "  a fascinating case study in open source economics."
        ;;
    apache | httpd)
        echo "  Apache HTTP Server: The open-source web server that"
        echo "  helped build the modern internet. Powers millions of"
        echo "  websites under the permissive Apache 2.0 license."
        ;;
    git)
        echo "  Git: Created by Linus Torvalds in 2005 after BitKeeper"
        echo "  revoked free access. A perfect example of why open"
        echo "  source tools matter — freedom cannot be taken away."
        ;;
    python3 | python)
        echo "  Python: A language built entirely by its community."
        echo "  The PSF License makes Python one of the most freely"
        echo "  usable languages in the world."
        ;;
    vlc)
        echo "  VLC: Born in a French university dorm room. Students"
        echo "  needed a video player that could do everything — so"
        echo "  they built one and gave it to the world under LGPL."
        ;;
    firefox)
        echo "  Firefox: A nonprofit's fight for an open web. Mozilla"
        echo "  proves that mission-driven open source can compete"
        echo "  against billion-dollar proprietary browsers."
        ;;
    *)
        echo "  $PACKAGE_ALT: An open-source tool contributing to the"
        echo "  global commons of free software."
        ;;
esac

echo ""
echo "========================================================"
