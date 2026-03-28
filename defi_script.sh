#!/bin/bash
# Simple bash script to calculate deposit and interest using bc

DEPOSIT=1000
RATE=0.05
INTEREST=$(echo "$DEPOSIT * $RATE" | bc -l)
TOTAL=$(echo "$DEPOSIT + $INTEREST" | bc -l)

cat <<MESSAGE
Deposit: $DEPOSIT
Interest: $INTEREST
Total with interest: $TOTAL
MESSAGE
