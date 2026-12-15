# 02 Hardware and memory

## Host

Lenovo ThinkCentre M920q, 2 x 8 GB DDR4-2400 SODIMM (16 GB), Proxmox VE.

## VM resource budget

| VM | VMID | RAM | Ballooning | Notes |
|---|---|---|---|---|
| Ubuntu-Wazuh | 100 | 8 GB | Off | Indexer heap capped at 2 GB |
| pfSense | 102 | 1 GB | Off | |
| Windows | 103 | 3 GB | On, min 2 GB | |
| Kali | 104 | 2 GB | On, min 1 GB | |
| **VMs total** | | **14 GB** | | |
| Proxmox host | | ~1.5 GB | | Leaves headroom with 8 GB swap |

Wazuh's documented minimum for the all-in-one install is 4 cores and 8 GB RAM. The indexer is Java/OpenSearch and fails or gets killed below that.

## Applying the budget

See [configs/proxmox/vm-memory.sh](../configs/proxmox/vm-memory.sh). Memory changes need a full VM shutdown, not a reboot.

Cap the indexer heap inside the Ubuntu VM so it does not grow into everything:

```bash
sudo sed -i 's/^-Xms.*/-Xms2g/; s/^-Xmx.*/-Xmx2g/' /etc/wazuh-indexer/jvm.options
sudo systemctl restart wazuh-indexer
```

Start order: pfSense, then Ubuntu (wait ~3 minutes for Wazuh), then Windows, then Kali.

## Verifying stability

```bash
# On the Proxmox host, with everything running:
free -h        # "available" should stay above about 1 GB
journalctl --since "6 hours ago" | grep -i "out of memory"   # should print nothing

# On Ubuntu:
journalctl --list-boots   # a single boot means no surprise reboots
```

With all four VMs running, the host showed 15 GiB total, 9.9 GiB used and 5.6 GiB available, with swap untouched.

## The investigation that mattered

The memory budget and the Ubuntu reboots are written up in full in the [troubleshooting log](06-troubleshooting-log.md#5-ubuntu-keeps-rebooting-after-the-wazuh-install).
