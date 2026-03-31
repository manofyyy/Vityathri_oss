#!/bin/bash

# Script 1: System Identity Report
# Author: MANOJ KUMAR G (24BSA10346)
# Course: Open Source Software

# Variables
STUDENT_NAME="MANOJ KUMAR G"
REG_NO="24BSA10346"
SOFTWARE_CHOICE="Python"

# System information
KERNEL=$(uname -r)
USER_NAME=$(whoami)
UPTIME=$(uptime -p)
DATE=$(date)
DISTRO=$(lsb_release -d | cut -f2)

# Output
echo "======================================"
echo " Open Source Audit - $STUDENT_NAME"
echo " Reg No: $REG_NO"
echo "======================================"

echo "Chosen Software : $SOFTWARE_CHOICE"
echo "Kernel Version  : $KERNEL"
echo "Current User    : $USER_NAME"
echo "Linux Distro    : $DISTRO"
echo "System Uptime   : $UPTIME"
echo "Current Date    : $DATE"

echo ""
echo "Linux is distributed under the GNU General Public License (GPL)."
