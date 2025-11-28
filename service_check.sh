#!/bin/bash

#==============variables==========

SERVICE="ssh"

if systemctl is-active --quiet "$SERVICE"; then
	echo "service is running."
else
	echo "service is NOT running."
fi


#=============================

#systemctl	Controls system services
#is-active	Check if a service is running
#--quiet	Hide output, only give exit code
#$SERVICE	Substitute service name variable
