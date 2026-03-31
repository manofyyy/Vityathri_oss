#!/bin/bash

# Script 3: Disk and Permission Auditor
# Author: MANOJ KUMAR G (24BSA10346)
# Course: Open Source Software

# Variables
STUDENT_NAME="MANOJ KUMAR G"
REG_NO="24BSA10346"

DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo "======================================"
echo " Disk and Permission Auditor"
echo " Student: $STUDENT_NAME"
echo " Reg No : $REG_NO"
echo "======================================"

echo ""
echo "Directory Audit Report"
echo "-------------------------------------"

for DIR in "${DIRS[@]}"
do
    if [ -d "$DIR" ]; then

        PERMS=$(ls -ld $DIR | awk '{print $1, $3, $4}')
        SIZE=$(du -sh $DIR 2>/dev/null | cut -f1)

        echo "$DIR => Permissions: $PERMS | Size: $SIZE"

    else
        echo "$DIR does not exist"
    fi
done

echo ""
echo "Checking Python installation location"

PYTHON_PATH=$(which python3)

if [ -f "$PYTHON_PATH" ]; then
    ls -l $PYTHON_PATH
else
    echo "Python binary not found."
fi