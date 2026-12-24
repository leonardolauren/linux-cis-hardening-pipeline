#!/usr/bin/env bash

if  [[ "$EUID" -ne 0 ]]; then
    echo "must run as root"
    exit 1
fi

check_shadow_perms(){
    local shadow_perm=$(stat -c "%a" /etc/shadow)
    local shadow_owner=$(stat -c "%U" /etc/shadow)
    if [[  ("$shadow_owner" == "root"  && "$shadow_perm" == 640) || ("$shadow_perm" == 600) || ("$shadow_perm" == 000) ]]; then
        echo "[PASS] you're good to go"
    else
        echo "[FAIL] ${shadow_owner} ${shadow_perm}"
        return 1
    fi

}

run_audit(){
    check_shadow_perms
}


case "$1" in
    --audit)
    run_audit
    ;;

    --remediate)
    echo "Remediation not implemented yet"
    ;;

    *) 
    echo "Unknown option: $1"
    echo "usage: pass --audit or --remediate"
    exit 1
    ;;

esac