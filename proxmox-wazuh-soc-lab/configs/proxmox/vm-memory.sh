#!/usr/bin/env bash
# Run on the Proxmox host with the VMs shut down. VMIDs match this lab.
set -euo pipefail
qm set 100 --memory 8192 --balloon 0          # Ubuntu-Wazuh
qm set 102 --memory 1024                      # pfSense
qm set 103 --memory 3072 --balloon 2048       # Windows
qm set 104 --memory 2048 --balloon 1024       # Kali

# Diagnostics
free -h
swapon --show
journalctl --since "1 day ago" | grep -iE "out of memory|killed process" || true
