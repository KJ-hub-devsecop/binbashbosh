#!/bin/bash

#==========================VARIABLES===========================

LOG_FILE="/home/kktjag18/worldbanc-main/private/transactions/2022.csv"
PATTERN="incorrect username"
THRESHOLD1=5
THRESHOLD2=20
THRESHOLD3=50
#===========================USER INPUT=================================

read -p "enter log file(default: /home/kktjag18/worldbanc-main/private/transactions/2022.csv): " input_file
read -p "enter pattern (default: incorect username): " input_pattern

LOG_FILE=${input_file:-$LOG_FILE}
PATTERN=${input_pattern:-$PATTERN}

#==========================CONDITIONS================================

if [[ ! -f "$LOG_FILE" ]]; then
	echo "no file found"
	exit 1
fi

#==========================FUNCTIONS==================================

count_matches() {
grep -c "$PATTERN" "$LOG_FILE"
}

#===========================MAIN LOGIC============================

COUNT=$(count_matches)

echo "scanning '$LOG_FILE' for '$PATTERN' "
echo "found '$COUNT' matches."

if [[ "$COUNT" -ge "$THRESHOLD" ]]; then
	echo "warning!!! username hacking DEFCON3"
else    echo "no warnings 5 or less login attempts"

fi

if [[ "$COUNT" -ge "$THRESHOLD" ]]; then
        echo "WARNING DEFCON2 20+ ATTEMPTS"
else    echo "no warnings 5 or less login attempts"

fi

if [[ "$COUNT" -ge "$THRESHOLD3" ]]; then
        echo "WARNING DEFON1 BRUTEFORCE ATTEMPTS RED TEAM REQUIRED CALL 0796******* ASAP!"

else	echo "no warnings 5 or less login attempts"

fi
