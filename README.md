# 👨‍💻 Hello, I'm Prayuj Acharya

### Cybersecurity | SOC Operations | Threat Detection | Security Analytics

<p align="left">   <a href="https://www.linkedin.com/in/prayuj-acharya/">     <img src="https://img.shields.io/badge/LinkedIn-Connect-0077B5?style=for-the-badge&logo=linkedin&logoColor=white" />   </a>   <img src="https://img.shields.io/badge/Focus-SOC%20%26%20Detection-red?style=for-the-badge" />   <img src="https://img.shields.io/badge/Status-Hands--On%20Labs-success?style=for-the-badge" /> </p>

---

## 🛡️ About Me

I'm a cybersecurity professional with experience in security product support, threat detection, SIEM analysis, and enterprise security technologies.

My experience includes working with security solutions such as **Zscaler, Splunk, Sumo Logic, and deception technology**, investigating security events, analyzing logs, researching threats, and supporting enterprise security environments.

This repository is my hands-on cybersecurity portfolio, where I document practical SOC labs, detection engineering experiments, security investigations, and automation projects.

My goal is to continuously strengthen my technical skills in **Security Operations, Threat Detection, Threat Hunting, and Detection Engineering** through practical, real-world scenarios.

---

## 🎯 Repository Objectives

This repository is dedicated to building and documenting practical cybersecurity projects that demonstrate my ability to:

- Monitor and analyze security events using SIEM platforms.
- Investigate suspicious activities and identify potential threats.
- Develop and test detection rules and queries.
- Analyze network traffic and detect malicious behavior.
- Perform threat hunting using security telemetry.
- Automate security workflows and repetitive SOC tasks.
- Document security investigations and incident response procedures.

---

## 🧪 Cybersecurity Projects

A collection of hands-on labs and projects that I am developing and documenting.

| Project                                                             | Description                                                                      | Status         |
| ------------------------------------------------------------------- | -------------------------------------------------------------------------------- | -------------- |
| 🔍 [SOC Detection Lab](https://github.com/prayuj-a/proxmox-wazuh-soc-lab)               | SIEM deployment, log collection, alert monitoring, and detection engineering.    | 🟡 In Progress |
| 🌐 [Network Traffic Analysis](./projects/network-traffic-analysis/) | Network packet analysis, suspicious traffic investigation, and attack detection. | 🔜 Planned     |
| 🎯 [Threat Hunting Lab](./projects/threat-hunting/)                 | Threat hunting exercises using security logs, indicators, and MITRE ATT&CK.      | 🔜 Planned     |
| ⚙️ [SOC Automation Lab](./projects/soc-automation/)                 | Security workflow automation and SOAR integrations.                              | 🔜 Planned     |
| 🧠 [Detection Engineering](./projects/detection-engineering/)       | Writing, testing, and improving detection rules for different attack techniques. | 🔜 Planned     |
| 🕵️ [Threat Intelligence Lab](./projects/threat-intelligence/)      | IOC research, threat analysis, and adversary behavior investigation.             | 🔜 Planned     |

*Project statuses will be updated as labs are developed and documented.*

---

## 🏠 Featured Lab: Proxmox + Wazuh SOC

<p>
  <img src="https://img.shields.io/badge/Proxmox-VE-E57000?style=for-the-badge&logo=proxmox&logoColor=white" alt="Proxmox VE" />
  <img src="https://img.shields.io/badge/Firewall-pfSense-212121?style=for-the-badge" alt="pfSense firewall" />
  <img src="https://img.shields.io/badge/SIEM-Wazuh%204.14-1679A7?style=for-the-badge" alt="Wazuh 4.14 target version" />
  <img src="https://img.shields.io/badge/Status-In%20Progress-d29922?style=for-the-badge" alt="In progress" />
</p>

### 🎯 My Goal

Build a home SOC where I can follow a security event from **activity → telemetry → detection → investigation → response**. I want to strengthen my skills for security analyst and threat intelligence roles by collecting logs, understanding attacker behavior, testing detections, and writing clear investigation reports.

This project supports my **Security+ studies and future CySA+ preparation**. Each completed exercise will include evidence, what I investigated, what I learned, and how I could improve the detection.

### 🗺️ Lab Architecture

```mermaid
flowchart TD
    Laptop["My laptop"] -->|Tailscale management| Host["Proxmox host"]
    Internet["Internet"] --- Router["Home router · 192.168.2.0/24"]

    subgraph Lab["Lenovo M920q · Proxmox VE · 16 GB RAM"]
        Host
        WAN["vmbr0 · WAN bridge"]
        FW["pfSense · VM 102 · 10.10.10.1"]
        LAN["vmbr2 · Lab LAN · 10.10.10.0/24"]
        Ubuntu["Ubuntu / Wazuh · VM 100 · 10.10.10.10"]
        Windows["Windows Server · VM 103 · 10.10.10.60"]
        Kali["Kali Linux · VM 104 · 10.10.10.50"]

        WAN --- FW
        FW --- LAN
        LAN --- Ubuntu
        LAN --- Windows
        LAN --- Kali
        Windows -.->|Planned agent and Sysmon logs| Ubuntu
        Kali -.->|Planned agent logs| Ubuntu
    end

    Router --- WAN
```

**Solid connections:** current network and management paths. **Dotted arrows:** planned log collection; Wazuh deployment is not complete.

- **One flat lab subnet:** VLAN segmentation is a later enhancement.
- **Home-network protection:** a pfSense LAN rule blocks lab traffic destined for `192.168.2.0/24`; internet access uses double NAT.
- **Same-subnet traffic:** Windows and Kali communicate directly. Windows Firewall restricts RDP to Kali's IP; pfSense does not filter traffic between them.
- **Remote management:** Tailscale runs on the Proxmox host only.

<details>
<summary>🖥️ View the VM specifications</summary>

| VM | Role | RAM | Address |
| --- | --- | --- | --- |
| Ubuntu-Wazuh · 100 | Planned Wazuh manager, indexer, and dashboard | 8 GB; ballooning off | `10.10.10.10` |
| pod-fw · 102 | pfSense firewall, DHCP, and gateway | 1 GB | `10.10.10.1` |
| Win-SRV · 103 | Windows endpoint; agent and Sysmon planned | 3 GB; minimum 2 GB | `10.10.10.60` |
| Kali · 104 | Benign simulations; agent planned | 2 GB; minimum 1 GB | `10.10.10.50` |

Ubuntu has a 60 GB virtual disk. The lab LAN bridge has no physical NIC or host IP.

</details>

### 🚦 Current Progress

*Last confirmed lab status: mid-December 2026.*

- [x] Deploy Proxmox, pfSense, Ubuntu, Windows, and Kali.
- [x] Configure the flat lab network, internet access, and home-subnet block rule.
- [x] Resolve the host RAM detection issue and VM instability.
- [x] Expand Ubuntu's logical volume to use available disk space.
- [ ] Resolve the Wazuh indexer installation failure.
- [ ] Enroll endpoints and begin detection exercises.

**Currently investigating:** the all-in-one installer fails at the indexer step. A leftover package is suspected, but the root cause is not yet confirmed.

### 🧪 What I Will Be Doing

| Stage | Exercise | Planned evidence |
| --- | --- | --- |
| 1 · Deploy & collect | Finish Wazuh deployment, enroll Windows and Kali, and collect Sysmon events | Agent connectivity and sample endpoint events |
| 2 · Monitor changes | Configure file integrity monitoring and vulnerability detection | File-change alerts and reviewed vulnerability findings |
| 3 · Detect & respond | Simulate repeated SSH authentication failures and test automatic blocking in the lab | Authentication alerts, response evidence, and recovery notes |
| 4 · Investigate | Run benign PowerShell simulations and map observations to MITRE ATT&CK T1059.001 | Process telemetry, an investigation timeline, and detection notes |

<details>
<summary>🔭 Explore the next enhancements</summary>

- Write and validate custom Wazuh rules with `wazuh-logtest`.
- Label my own RDP logons from Kali without suppressing the events.
- Forward pfSense logs for network visibility.
- Explore VirusTotal enrichment and Sigma rule conversion.
- Evaluate Atomic Red Team and Caldera for controlled lab simulations.
- Add VLAN segmentation and revisit endpoint isolation.
- Build short investigation reports with screenshots, findings, and tuning ideas.

These are planned enhancements, not completed capabilities. All exercises use benign or simulated activity on lab systems.

</details>

### 🛠️ Lessons From Building It

One of the biggest lessons arrived before the first alert: the host detected only half of its installed RAM, and the OOM killer terminated the Ubuntu VM. Reseating the memory restored the full 16 GB. Troubleshooting infrastructure is part of building a reliable SOC, and I am documenting those lessons alongside the security exercises.

[📂 SOC lab repository](https://github.com/prayuj-a/proxmox-wazuh-soc-lab) · **In Progress**  
*The separate lab repository is not currently accessible through this link; this overview records the latest confirmed progress.*

---

## 🧰 Technical Skills & Tools

### 📊 SIEM & Security Analytics

<p>   <img src="https://img.shields.io/badge/Splunk-000000?style=for-the-badge&logo=splunk&logoColor=white" />   <img src="https://img.shields.io/badge/Sumo_Logic-000099?style=for-the-badge&logo=sumologic&logoColor=white" />   <img src="https://img.shields.io/badge/Microsoft_Sentinel-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white" />   <img src="https://img.shields.io/badge/Elastic-005571?style=for-the-badge&logo=elastic&logoColor=white" />   <img src="https://img.shields.io/badge/Wazuh-1679A7?style=for-the-badge&logoColor=white" /> </p>

### 🌐 Network Security & Traffic Analysis

<p>   <img src="https://img.shields.io/badge/Wireshark-1679A7?style=for-the-badge&logo=wireshark&logoColor=white" />   <img src="https://img.shields.io/badge/Suricata-EF3B2D?style=for-the-badge&logoColor=white" />   <img src="https://img.shields.io/badge/Nmap-4682B4?style=for-the-badge&logoColor=white" />   <img src="https://img.shields.io/badge/Zscaler-0090D0?style=for-the-badge&logoColor=white" /> </p>

### 🖥️ Endpoint & Identity Security

<p>   <img src="https://img.shields.io/badge/Microsoft_Defender-00A4EF?style=for-the-badge&logo=microsoft&logoColor=white" />   <img src="https://img.shields.io/badge/CrowdStrike-FC0000?style=for-the-badge&logo=crowdstrike&logoColor=white" />   <img src="https://img.shields.io/badge/Active_Directory-003366?style=for-the-badge&logo=microsoft&logoColor=white" />   <img src="https://img.shields.io/badge/Entra_ID-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white" />   <img src="https://img.shields.io/badge/Okta-007DC1?style=for-the-badge&logo=okta&logoColor=white" /> </p>

### 🔎 Vulnerability Assessment & Penetration Testing

<p>   <img src="https://img.shields.io/badge/Nessus-00AEEF?style=for-the-badge&logoColor=white" />   <img src="https://img.shields.io/badge/Qualys-ED2E26?style=for-the-badge&logoColor=white" />   <img src="https://img.shields.io/badge/Burp_Suite-FF6633?style=for-the-badge&logoColor=white" />   <img src="https://img.shields.io/badge/OpenVAS-4B8B3B?style=for-the-badge&logoColor=white" /> </p>

### 💻 Scripting & Query Languages

<p>   <img src="https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white" />   <img src="https://img.shields.io/badge/PowerShell-5391FE?style=for-the-badge&logo=powershell&logoColor=white" />   <img src="https://img.shields.io/badge/Bash-121011?style=for-the-badge&logo=gnubash&logoColor=white" />   <img src="https://img.shields.io/badge/KQL-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white" /> </p>

---

## 🧠 Areas of Interest

- Security Operations Center (SOC)
- Threat Detection & Analysis
- Threat Hunting
- Detection Engineering
- SIEM Implementation & Log Analysis
- MITRE ATT&CK Framework
- Network Security Monitoring
- Endpoint Detection & Response (EDR)
- Security Automation & SOAR
- Threat Intelligence
- Deception Technology

---

## 🎓 Certifications

<p>   <img src="https://img.shields.io/badge/ISC2-Certified%20in%20Cybersecurity-003366?style=for-the-badge&logo=isc2&logoColor=white" />  <img src="https://img.shields.io/badge/CEH-red?style=for-the-badge" />
<img src="https://img.shields.io/badge/CPTE-444444?style=for-the-badge" />   <img src="https://img.shields.io/badge/Sophos-Central%20Detection%20%26%20Response-0085CA?style=for-the-badge&logo=sophos&logoColor=white" />   <img src="https://img.shields.io/badge/Zscaler-Zero%20Trust%20Certified%20Architect-0090D0?style=for-the-badge" />   <img src="https://img.shields.io/badge/CompTIA-A%2B-EA1D25?style=for-the-badge&logo=comptia&logoColor=white" />   <img src="https://img.shields.io/badge/Fortinet-NSE%20Level%201-EE3124?style=for-the-badge&logo=fortinet&logoColor=white" /> 
<img src="https://img.shields.io/badge/CompTIA-Security%2B%20(In%20Progress)-E11D48?style=for-the-badge&logo=comptia&logoColor=white" /> <img src="https://img.shields.io/badge/Microsoft-SC--200%20(In%20Progress)-0078D4?style=for-the-badge&logo=microsoft&logoColor=white" /></p>
---

## 📂 Repository Structure

```text
SOC-Detection-Portfolio/
│
├── README.md
│
├── projects/
│   ├── soc-detection-lab/
│   ├── network-traffic-analysis/
│   ├── threat-hunting/
│   ├── soc-automation/
│   ├── detection-engineering/
│   └── threat-intelligence/
│
├── detection-rules/
│   ├── sigma/
│   ├── splunk/
│   └── kql/
│
├── scripts/
│   ├── powershell/
│   └── python/
│
└── documentation/
    ├── investigation-reports/
    └── lab-notes/
```

---

## 📈 Continuous Learning

Cybersecurity is constantly evolving, and so is this repository.

I will be regularly adding new labs, detection rules, investigation reports, scripts, and technical documentation as I continue developing my SOC and detection engineering skills.

**The objective is simple: Learn. Build. Detect. Investigate. Improve.**

---

## 🤝 Let's Connect

I'm always interested in connecting with cybersecurity professionals, SOC analysts, threat hunters, and security enthusiasts.

<p>   <a href="https://www.linkedin.com/in/prayuj-acharya/">     <img src="https://img.shields.io/badge/LinkedIn-Prayuj%20Acharya-0077B5?style=for-the-badge&logo=linkedin&logoColor=white" />   </a> </p>
---

\<p align="center">
&#x20; \<b>⚡ Building skills, one detection at a time.\</b>
\</p>
