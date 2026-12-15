# Proxmox Wazuh SOC Home Lab

A home security-operations lab built on a single mini PC: a **pfSense** firewall, a **Wazuh** SIEM, a **Windows** endpoint and a **Kali** attacker, all running as Proxmox VMs. The goal is hands-on detection, response and MITRE ATT&CK mapping, while studying for **CompTIA Security+** and then **CySA+**.

This repo documents the design, the build steps, the configs I used, and, just as important, **every problem I hit and how I diagnosed it**.

> **Status:** infrastructure and network are working. The Wazuh all-in-one install is being finished. See [Project status](#project-status) for what is done, in progress and planned.

## Architecture

```mermaid
flowchart LR
    Internet((Internet)) --- Home[Home router<br/>192.168.2.1]
    Home ---|WAN vmbr0| FW[pfSense<br/>10.10.10.1]
    subgraph LAB[Lab network 10.10.10.0/24 - Proxmox bridge vmbr2]
        FW
        SIEM[Ubuntu + Wazuh<br/>10.10.10.10<br/>Manager / Indexer / Dashboard]
        WIN[Windows endpoint<br/>10.10.10.60<br/>Wazuh agent + Sysmon]
        KALI[Kali attacker<br/>10.10.10.50<br/>Wazuh agent]
    end
    WIN -. logs 1514/tcp .-> SIEM
    KALI -. logs 1514/tcp .-> SIEM
    KALI == attacks ==> WIN
    KALI == attacks ==> SIEM
```

| VM | Role | IP | RAM |
|---|---|---|---|
| pfSense | Firewall, DHCP, internet gateway | 10.10.10.1 | 1 GB |
| Ubuntu Server | Wazuh manager, indexer, dashboard | 10.10.10.10 | 8 GB |
| Windows | Victim endpoint, Wazuh agent, Sysmon | 10.10.10.60 | 3 GB |
| Kali Linux | Attacker, Wazuh agent | 10.10.10.50 | 2 GB |

**Host:** Lenovo ThinkCentre M920q, 16 GB RAM (2 x 8 GB DDR4), Proxmox VE.

Design decision: a **flat network** first, with VLANs and a true air-gap deferred as a later enhancement. I started with VLANs and spent more time debugging networking than learning detection, so I rebuilt from a simpler foundation. Details in [docs/01-architecture.md](docs/01-architecture.md).

## Documentation

| Doc | What it covers |
|---|---|
| [01 Architecture](docs/01-architecture.md) | Network design, decisions, trade-offs |
| [02 Hardware and memory](docs/02-hardware-and-memory.md) | RAM budget, ballooning, OOM investigation |
| [03 pfSense setup](docs/03-pfsense-setup.md) | Interfaces, DHCP, the two settings that break internet |
| [04 Wazuh deployment](docs/04-wazuh-deployment.md) | Install, agents, Sysmon |
| [05 SOC exercises roadmap](docs/05-soc-exercises-roadmap.md) | 4-week plan: FIM, vulnerability detection, active response, MITRE |
| [06 Troubleshooting log](docs/06-troubleshooting-log.md) | Real problems, root causes and fixes |
| [07 Security and safety](docs/07-security-and-safety.md) | Isolating the lab, RDP allowlist, what is safe to run |

Config files are in [`configs/`](configs/).

## Project status

- [x] Proxmox host, bridges and four VMs created
- [x] pfSense firewall with DHCP and internet access, surviving reboot
- [x] Flat 10.10.10.0/24 lab network
- [x] Host RAM problem diagnosed and fixed (see troubleshooting log)
- [x] Disk expanded to use the full 60 GB
- [ ] Wazuh all-in-one install (in progress, debugging the indexer install)
- [ ] Windows and Kali agents enrolled, Sysmon forwarding
- [ ] Week 2: file integrity monitoring and vulnerability detection
- [ ] Week 3: SSH brute force with automatic block (active response)
- [ ] Week 4: MITRE ATT&CK mapping of simulated attacks
- [ ] Later: VLAN segmentation and a fully air-gapped Windows victim

## Skills this lab demonstrates

- Virtualization: Proxmox networking, bridges, resource planning, ballooning
- Network security: pfSense rules, NAT, DHCP, host firewall allowlisting
- SIEM engineering: Wazuh deployment, agents, custom rules, active response
- Detection: Sysmon telemetry, MITRE ATT&CK mapping, FIM, CVE scanning
- Troubleshooting: reading kernel logs, root-cause analysis, documenting fixes

## Safety

The lab is internet-connected but should not reach the home network. Only benign or simulated attacks run on it. See [docs/07-security-and-safety.md](docs/07-security-and-safety.md).

## License

MIT, see [LICENSE](LICENSE).
