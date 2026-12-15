# 01 Architecture

## Goal

A realistic but small SOC environment: generate attacks, collect telemetry, detect, respond, and map what I see to MITRE ATT&CK.

## Network

| Network | Purpose |
|---|---|
| Home LAN 192.168.2.0/24 | Upstream. pfSense WAN gets a DHCP address from the home router |
| Lab LAN 10.10.10.0/24 | All lab VMs, behind pfSense |

Proxmox bridges:

- `vmbr0`: WAN side, attached to the physical NIC
- `vmbr2`: lab LAN, no IP and no physical NIC (VM-to-VM only, reaches the internet via pfSense)

pfSense is double-NATed behind the home router. That matters: pfSense blocks private source addresses on WAN by default, which breaks internet access in this setup (see the troubleshooting log).

## Decision: flat network first

My first design used VLANs to separate the victim from everything else, with an air-gapped Windows VM that still shipped logs to Wazuh. In practice, VLAN tags, inter-VLAN rules and a management dependency loop (needing a VM to reach the firewall GUI before the rules existed) consumed the time I wanted for SOC work.

| | Flat network | VLANs plus air-gap |
|---|---|---|
| Setup effort | Low | High |
| Debugging surface | Small | Large |
| Realism | Typical training lab | Closer to production |
| Chosen for now | Yes | Deferred |

The flat network lets me start detection work immediately. VLANs and the air-gap come back later as an enhancement on a foundation that already works.

## Log flow

Agents on Windows and Kali send logs to the Wazuh manager over TCP 1514 (enrollment on 1515). The manager decodes and rules them, Filebeat ships alerts to the indexer, and the dashboard (HTTPS on 443) presents them.

## Trade-offs I accepted

- On a flat network, Kali and Windows talk directly without passing the firewall, so pfSense cannot filter that traffic. Host firewalls do the filtering (see the RDP allowlist in [07](07-security-and-safety.md)).
- The lab can reach the internet through pfSense. A block rule stops it reaching the home LAN.
