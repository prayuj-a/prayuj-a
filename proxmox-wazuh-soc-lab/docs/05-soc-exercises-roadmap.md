# 05 SOC exercises roadmap

Each stage ends with evidence for the portfolio (screenshots in [`evidence/`](../evidence/)) and a VM snapshot.

## Week 1: Deploy

- Install Wazuh, enroll the Windows and Kali agents, add Sysmon on Windows.
- Done when: two active agents and a Sysmon Event ID 1 in Security Events.

## Week 2: Monitoring

**File integrity monitoring.** Watch a directory in real time and create, change and delete a file.

```xml
<directories realtime="yes" check_all="yes">/var/www</directories>
```

**Vulnerability detection.** Enable CVE scanning of each agent's installed software.

```xml
<vulnerability-detection>
  <enabled>yes</enabled>
  <interval>5m</interval>
  <run_on_start>yes</run_on_start>
</vulnerability-detection>
```

Full snippets: [configs/wazuh/ossec-fim-vuln.xml](../configs/wazuh/ossec-fim-vuln.xml).

## Week 3: Detect and automatically block

SSH brute force from Kali with Hydra against the Ubuntu server. Wazuh rules 5710, 5712 and 5716 detect it and the `firewall-drop` active response blocks the source for 10 minutes. Config: [configs/wazuh/ossec-active-response.xml](../configs/wazuh/ossec-active-response.xml).

Cycle to document: attack, detection, automatic block, validation (connection refused), block lifts.

## Week 4: MITRE ATT&CK mapping

Run suspicious PowerShell on Windows (for example with `-ExecutionPolicy Bypass`), confirm Sysmon logs it (Event IDs 1 and 11), then find the Wazuh alert and its mapped technique (T1059.001, tactic Execution). Write a short explanation of the technique in your own words.

## Extensions

- Write custom rules and decoders ([configs/wazuh/local_rules.xml](../configs/wazuh/local_rules.xml))
- Test rules offline with `wazuh-logtest`
- Forward pfSense firewall logs to Wazuh for cross-source correlation
- VirusTotal enrichment of file hashes from FIM
- Atomic Red Team and Caldera for repeatable adversary emulation
- Convert a Sigma rule into a Wazuh rule
- Later: VLAN segmentation and an air-gapped Windows victim that still ships logs

## Certification mapping

| Exercise | Security+ | CySA+ |
|---|---|---|
| Firewall rules, NAT, allowlisting | Network security | |
| Log collection and SIEM | Security operations | Security operations |
| Vulnerability detection | Vulnerability management | Vulnerability management |
| Brute force and active response | Threats and attacks | Incident response |
| MITRE ATT&CK mapping | | Threat detection and analysis |
