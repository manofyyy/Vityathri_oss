#!/bin/bash

# Script 4: Log File Analyzer
# Author: MANOJ KUMAR G (24BSA10346)
# Course: Open Source Software

# Variables
STUDENT_NAME="MANOJ KUMAR G"
REG_NO="24BSA10346"

LOGFILE=$1
KEYWORD=${2:-"error"}

COUNT=0

echo "======================================"
echo " Log File Analyzer"
echo " Student: $STUDENT_NAME"
echo " Reg No : $REG_NO"
echo "======================================"

echo ""

# Check if file exists
if [ ! -f "$LOGFILE" ]; then
    echo "Error: File $LOGFILE not found."
    exit 1
fi

# Count keyword occurrences
while IFS= read -r LINE
do
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))
    fi
done < "$LOGFILE"

echo "Keyword '$KEYWORD' found $COUNT times in $LOGFILE"

echo ""
echo "Last matching log entries:"
grep -i "$KEYWORD" "$LOGFILE" | tail -5