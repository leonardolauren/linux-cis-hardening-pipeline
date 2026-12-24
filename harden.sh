#!/usr/bin/env bash

if  [[ "$EUID" -ne 0 ]]; then
    echo "must run as root"
    exit 1
fi


echo"usage: pass --audit or --remediate"

case "$1" in
    --audit)
    echo "audit"
    ;;

    --remediate)
    echo "Remediation not implemented yet"
    ;;

    *) 
    echo "Unknown option: $1"
    exit 1
    ;;

esac