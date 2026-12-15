# 07 Security and safety

## Keep the lab away from the home network

The lab can reach the internet through pfSense, which also gives it a path to the home LAN. Block that.

pfSense > Firewall > Rules > LAN > Add:

- Action: Block
- Protocol: Any
- Source: LAN subnet
- Destination: 192.168.2.0/24 (the home subnet)
- Place it **above** the default allow-all rule, then save and apply.

This gives most of the benefit of an air-gap while keeping updates working.

## What I run on a flat, internet-connected lab

| Safe now | Not until a full air-gap |
|---|---|
| Hydra brute force against lab VMs | Real malware samples |
| nmap scans of the lab subnet | Live ransomware or worms |
| Atomic Red Team, Caldera, EICAR | Anything that self-propagates |
| Metasploit against a lab victim | Live C2 implants |

## RDP allowlist: Kali to Windows only

Kali and Windows are on the same subnet, so pfSense never sees their traffic. The allowlist lives on the Windows host firewall. Script: [configs/windows/rdp-allowlist.ps1](../configs/windows/rdp-allowlist.ps1).

Test: from Kali, `xfreerdp /v:10.10.10.60 /u:<user>` connects. From Ubuntu, `nc -zv 10.10.10.60 3389` times out.

A Wazuh rule ([configs/wazuh/local_rules.xml](../configs/wazuh/local_rules.xml), rule 100110) labels my own successful RDP logons from Kali at a low level so they are not mistaken for an attack. It does not suppress anything: failed logons still alert at full level. A successful logon by an attacker from the Kali IP would also match the label, so I note my own session times.

## Clipboard and file sharing

- Pasting text I wrote into a VM is low risk. Beware pastejacking when copying from web pages.
- Shared clipboard and drive redirection with the Windows victim stay **off** during attack exercises.
- Output from a compromised VM is read, never run.

## Remote access

Management access to Proxmox goes over a private mesh VPN only. Nothing is exposed to the internet, and the VPN client is not installed on the attacker or victim VMs.

## Credentials

No passwords, API keys or the Wazuh install tarball are committed to this repo. `.gitignore` excludes them. Change every default credential (pfSense admin, Wazuh admin) on first login.
