#!/bin/bash

USAGE=$(df / | awk 'NR==2 {gsub(/%/, "", $5); print $5}')
THRESHOLD=80

if [[ $USAGE -gt $THRESHOLD ]]; then
	echo "WARNING usage is ${USAGE}%"
else

	echo "disk usage ok: ${USAGE}%"

fi



#=====================================

#df /	Disk usage of root filesystem
#awk	Text processing tool
#NR==2	Second line of output
#$5	Column 5 (percentage)
#gsub(/%/, "", $5)	Remove the % symbol
#$(...)	Run and capture output
#[[ ... ]]	Advanced test condition
#-ge	Greater than or equal
#${USAGE}	Variable expansion
