DevSecOps Utility Scripts

A small collection of Bash scripts for common system and security tasks.
These scripts are lightweight, quick to run, and designed to be used in automation, CI/CD steps, or basic troubleshooting.
I have also written more structured versions of the same scripts for thoses looking for more readable outcomes along with
some explanantion on the code used.
Included Scripts

healthcheck
Basic availability check for a service or endpoint.

port_check
Verifies whether a specific port is listening.

disk_alert
Retrieves current disk usage percentage.

cpu_mem
Quick snapshot of CPU and memory activity.

log_clean
Removes old log files based on age.

hash_check
Generates and compares file hashes.

secrets_scan
Searches for hardcoded secrets or credentials.

backup
Simple directory compression and backup.

Usage

Make any script executable:

chmod +x script.sh


Run it:

./script.sh


Each script is self-contained and works on most Linux environments.

Purpose

This repo serves as a compact set of reusable command-line tools for day-to-day DevSecOps and system maintenance tasks.
