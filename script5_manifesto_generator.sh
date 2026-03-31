#!/bin/bash
# ============================================================
# Script 5: Open Source Manifesto Generator
# Author: Ayush Shukla | Reg No: 24BAI10735
# Course: Open Source Software | OSS Capstone Project
# Description: Asks the user 3 interactive questions and
#              generates a personalised open source philosophy
#              statement, saved to a .txt file.
# ============================================================

# --- Alias concept demonstration ---
# In a real shell session, you could define: alias today='date +%d\ %B\ %Y'
# Here we show the concept via a comment and use the command directly
# alias today='date "+%d %B %Y"'

echo "========================================================"
echo "      OPEN SOURCE MANIFESTO GENERATOR"
echo "  Student: Ayush Shukla | Reg: 24BAI10735"
echo "========================================================"
echo ""
echo "  Answer three questions to generate your personal"
echo "  open source philosophy manifesto."
echo ""
echo "--------------------------------------------------------"

# --- Read user input interactively using 'read' command ---

# Question 1: Ask for a tool they use every day
read -p "  1. Name one open-source tool you use every day: " TOOL

# Question 2: Ask what freedom means in one word
read -p "  2. In one word, what does 'freedom' mean to you? " FREEDOM

# Question 3: Ask what they would build and share freely
read -p "  3. Name one thing you would build and share freely: " BUILD

echo ""

# --- Get current date for the manifesto ---
DATE=$(date '+%d %B %Y')

# --- Get current username for the filename ---
USERNAME=$(whoami)

# --- Output filename: personalised using username ---
OUTPUT="manifesto_${USERNAME}.txt"

# --- String concatenation: build the manifesto paragraph ---
# Using heredoc (<<) to write multi-line text cleanly
# '>' creates/overwrites the file, '>>' appends

# Write the manifesto to file using echo and >>
# First clear or create the file
echo "" > "$OUTPUT"

# --- Write manifesto content to file ---
{
    echo "========================================================"
    echo "        MY OPEN SOURCE MANIFESTO"
    echo "  By: Ayush Shukla (24BAI10735)"
    echo "  Date: $DATE"
    echo "========================================================"
    echo ""
    echo "  Every day, I rely on $TOOL — a piece of software that"
    echo "  someone built, shared, and gave to the world for free."
    echo "  Not free as in worthless, but free as in $FREEDOM."
    echo ""
    echo "  Open source taught me that the most powerful thing a"
    echo "  developer can do is not to lock their work away, but"
    echo "  to release it — to say: here is what I made, take it,"
    echo "  improve it, and pass it on."
    echo ""
    echo "  I believe in a world where knowledge belongs to everyone."
    echo "  That is why, if I could build one thing and share it freely,"
    echo "  it would be: $BUILD."
    echo ""
    echo "  Standing on the shoulders of giants — every open source"
    echo "  contributor who came before me made my work possible."
    echo "  It is my turn to do the same."
    echo ""
    echo "  Signed: Ayush Shukla"
    echo "  Registration: 24BAI10735"
    echo "  Course: Open Source Software"
    echo "  Date: $DATE"
    echo "========================================================"
} >> "$OUTPUT"

# --- Confirm the file was saved ---
echo "--------------------------------------------------------"
echo "  [✔] Manifesto saved to: $OUTPUT"
echo "--------------------------------------------------------"
echo ""

# --- Display the manifesto using cat ---
cat "$OUTPUT"

echo ""
echo "========================================================"
echo "  Done! Your manifesto is saved as '$OUTPUT'"
echo "========================================================"
