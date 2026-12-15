# 04 Wazuh deployment (4.14)

Official quickstart: https://documentation.wazuh.com/4.14/quickstart.html

## Requirements

- 64-bit Ubuntu (20.04 to 24.04)
- 4 CPU cores, 8 GB RAM, at least 50 GB disk for the all-in-one install
- Internet access from the VM

Check the disk before installing. Ubuntu's installer allocates only about half of a LVM disk to `/` by default:

```bash
df -h /
sudo vgs
sudo lvextend -l +100%FREE -r /dev/mapper/ubuntu--vg-ubuntu--lv
```

## Install

```bash
# Clean any failed attempt first (safe even if nothing is installed):
curl -sO https://packages.wazuh.com/4.14/wazuh-install.sh
sudo bash ./wazuh-install.sh -u

# Kernel setting the indexer needs:
sudo sysctl -w vm.max_map_count=262144
echo "vm.max_map_count=262144" | sudo tee -a /etc/sysctl.conf

# Confirm nothing is holding the indexer ports (should print nothing):
sudo ss -tulpn | grep -E ':9200|:9300'

# Install:
sudo bash ./wazuh-install.sh -a
```

The installer prints the `admin` password at the end. Save it. To recover it later:

```bash
sudo tar -O -xvf wazuh-install-files.tar wazuh-install-files/wazuh-passwords.txt
```

Do not commit that file or the tarball (both are in `.gitignore`).

## Verify

```bash
sudo systemctl status wazuh-indexer wazuh-manager wazuh-dashboard --no-pager | grep -E "●|Active"
sudo ss -tlnp | grep 443
```

Dashboard: `https://10.10.10.10` from a lab VM (accept the self-signed certificate).

## Enroll agents

Dashboard > Agents > Deploy new agent. It generates the install command with the manager address filled in.

Windows (PowerShell as Administrator):

```powershell
msiexec.exe /i wazuh-agent.msi /q WAZUH_MANAGER="10.10.10.10" WAZUH_AGENT_NAME="windows"
NET START WazuhSvc
```

Kali:

```bash
sudo WAZUH_MANAGER="10.10.10.10" WAZUH_AGENT_NAME="kali" dpkg -i wazuh-agent_*_amd64.deb
sudo systemctl daemon-reload
sudo systemctl enable --now wazuh-agent
```

## Sysmon on Windows

Install Sysmon with a community config, then forward its channel to Wazuh. See [configs/windows/sysmon-localfile.xml](../configs/windows/sysmon-localfile.xml). Restart the agent with `Restart-Service WazuhSvc`.
