#!/bin/bash

#=====variable==============

URL="https://google.com"

if curl -Is "$URL" | grep "200" >/dev/null; then
	echo "site is healthy" 
else
	echo "site is DOWN!"
fi

#==================================description==========

#Thing	Meaning
#curl	Sends web requests
#-I	HEAD request (just headers)
#-s	Silent mode
#`	`
#grep "200	Search for HTTP 200 OK
#>/dev/null	Redirect only standard output to nothing
#if …; then	Condition
#else	Alternative
#fi	End

