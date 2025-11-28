#!/bin/bash 

#===========variable====

PORT=22

if ss -tln | grep ":$PORT" .>dev/null; then
	echo "port $PORT is open"
else
	echo "port $PORT is closed"

fi

#==========================

#ss	Tool to list sockets/ports
#-t	TCP ports
#-l	Listening ports
#-n	Numeric output (don’t resolve names)
#grep ":$PORT	Look for :22
#"$PORT	Expands the PORT variable
