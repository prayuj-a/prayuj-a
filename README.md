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
| 🔍 [SOC Detection Lab](https://github.com/prayuj-a/Wazuh_SOC_Lab)               | SIEM deployment, log collection, alert monitoring, and detection engineering.    | 🟡 In Progress |
| 🌐 [Network Traffic Analysis](./projects/network-traffic-analysis/) | Network packet analysis, suspicious traffic investigation, and attack detection. | 🔜 Planned     |
| 🎯 [Threat Hunting Lab](./projects/threat-hunting/)                 | Threat hunting exercises using security logs, indicators, and MITRE ATT&CK.      | 🔜 Planned     |
| ⚙️ [SOC Automation Lab](./projects/soc-automation/)                 | Security workflow automation and SOAR integrations.                              | 🔜 Planned     |
| 🧠 [Detection Engineering](./projects/detection-engineering/)       | Writing, testing, and improving detection rules for different attack techniques. | 🔜 Planned     |
| 🕵️ [Threat Intelligence Lab](./projects/threat-intelligence/)      | IOC research, threat analysis, and adversary behavior investigation.             | 🔜 Planned     |

*Project statuses will be updated as labs are developed and documented.*

---

## 🏠 Featured Lab: Proxmox + Wazuh SOC

### Security Operations | Threat Detection | Investigation | Continuous Learning

![Proxmox](https://img.shields.io/badge/Platform-Proxmox-E57000?style=for-the-badge)
![Wazuh](https://img.shields.io/badge/SIEM-Wazuh-1679A7?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-In%20Progress-d29922?style=for-the-badge)

---

### 🎯 My Goal

Build a home SOC where I can follow an event from **activity → telemetry → detection → investigation → response**. This project develops my security analyst and threat intelligence skills through practical monitoring, controlled simulations, and clear investigation reports.

The work supports my **Security+ studies and future CySA+ preparation**. Each completed exercise will document evidence, findings, limitations, and lessons learned.

### 🗺️ Architecture

```mermaid
flowchart TD
    subgraph Platform["Virtual lab · logical overview"]
        Firewall["Firewall / gateway"] --- Network["Lab network"]
        Network --- SIEM["Wazuh on Ubuntu"]
        Network --- Windows["Windows endpoint"]
        Network --- Linux["Linux test endpoint"]
        Windows -.->|Planned telemetry| SIEM
        Linux -.->|Planned telemetry| SIEM
    end
```

*Illustrative logical design, not a map of personal-network or remote-access infrastructure. Dotted arrows represent planned telemetry.*


### 🚦 Current Progress

*Latest confirmed technical status: mid-December 2026.*

- [x] Deploy Proxmox and the firewall, Ubuntu, Windows, and Linux lab VMs.
- [x] Configure lab networking and a home-network protection rule.
- [x] Resolve host memory detection and VM stability problems.
- [x] Expand the Ubuntu root logical volume.
- [ ] Resolve the Wazuh indexer installation failure.
- [ ] Enroll agents and collect endpoint telemetry.
- [ ] Complete detection and response exercises.

**Current blocker:** the indexer installer fails early. An incomplete package state is suspected, but the cause has not been confirmed.

### 🧪 What I Will Be Doing

| Stage | Exercise | Planned evidence |
| --- | --- | --- |
| 1 · Deploy & collect | Complete Wazuh, enroll endpoints, add Sysmon | Healthy components and sample events |
| 2 · Monitor | File integrity monitoring and vulnerability detection | Explained change alerts and reviewed findings |
| 3 · Detect & respond | Controlled SSH authentication-failure simulations and automatic blocking | Alerts, response validation, and recovery notes |
| 4 · Investigate | Benign PowerShell simulations mapped to T1059.001 | Process context, timeline, and detection analysis |

<details>
<summary>🔭 Explore planned enhancements</summary>

- Custom Wazuh rules and validation with `wazuh-logtest`.
- Label authorized RDP logons without suppressing telemetry.
- Firewall log forwarding and detection tuning.
- VirusTotal enrichment with private-data review.
- Sigma conversion and controlled Atomic Red Team / Caldera exercises.
- Segmentation and endpoint-isolation improvements.

These are planned capabilities, not completed results.

</details>

### 🛠️ What Broke / What I Learned

The host initially detected only half of its installed memory. The OOM killer terminated the SIEM VM, making the problem look like guest instability. Reseating the memory resolved the detection issue.

**Lesson:** investigate the virtualization host as well as the guest, and separate confirmed evidence from plausible causes.

### 🛡️ Publication Notes

This portfolio uses role names and documentation-only example addresses. Personal-network addressing, remote-access details, host identifiers, and credentials are omitted. No raw logs or screenshots are included yet.

All exercises use benign or simulated activity on lab systems. The lab is internet-connected, not air-gapped.

---

[📂 Explore the Wazuh SOC Lab](https://github.com/prayuj-a/Wazuh_SOC_Lab)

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
