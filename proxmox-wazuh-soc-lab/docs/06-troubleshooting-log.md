# 06 Troubleshooting log

Real problems from building this lab, in the order I hit them. Format: symptom, root cause, fix, lesson.

## 1. pfSense has no internet, but the VMs behind it do

- **Symptom:** `ping 8.8.8.8` failed from pfSense. `netstat -rn | grep default` printed nothing.
- **Root cause:** two things. No default gateway was set, so there was no default route. Also pfSense was behind my home router, so its WAN had a private 192.168.2.x address, and the default *Block private networks* and *Block bogon networks* options on WAN dropped the traffic.
- **Fix:** set *Default gateway IPv4* to `WAN_DHCP` (System > Routing > Gateways) and untick both block options (Interfaces > WAN). A temporary `route add default 192.168.2.1` proved the diagnosis, but only the saved settings survive a reboot.
- **Lesson:** test connectivity in layers (link, gateway, route, DNS), and always reboot-test a "fix".

## 2. VM got no IP address

- **Symptom:** Ubuntu got no DHCP lease after I tagged its NIC with VLAN 10.
- **Root cause:** the VLAN did not exist on pfSense yet, so nothing was answering DHCP on that tag.
- **Fix:** leave the VLAN tag blank until the VLAN exists. Later I dropped VLANs entirely for the flat design.
- **Lesson:** build and test each layer before depending on it.

## 3. Reaching the pfSense GUI with no desktop VM

- **Symptom:** needed the web UI to write firewall rules, but no VM could reach it. An SSH-tunnel plan created a dependency loop.
- **Root cause:** the firewall GUI is only on the LAN, and the rules to reach it did not exist yet.
- **Fix:** put Kali on the LAN bridge and use its browser. Choose *Revert to HTTP* on the console so the GUI is plain `http://10.10.10.1` (HTTPS gave certificate and port confusion).
- **Lesson:** plan a management path before locking anything down.

## 4. Commands that do not exist on that OS

- **Symptom:** `dhclient: not found` on Ubuntu 24.04, `illegal option -r` on pfSense, `last` missing on Ubuntu.
- **Root cause:** Ubuntu 24.04 uses systemd-networkd and netplan, pfSense is FreeBSD (it uses `dhcpcd`), and `last` is not installed by default.
- **Fix:** `netplan apply`, `dhcpcd -n vtnet0`, and `journalctl --list-boots`.
- **Lesson:** do not carry commands between distributions without checking them.

## 5. Ubuntu keeps rebooting after the Wazuh install

- **Symptom:** the Wazuh VM restarted by itself, repeatedly, once everything ran.
- **Evidence (Proxmox host):**

```text
journalctl --since "1 day ago" | grep -iE "out of memory|oom|killed process"
kernel: Out of memory: Killed process 2544258 (kvm) total-vm:9028128kB, anon-rss:5236744kB
systemd[1]: 100.scope: Failed with result 'oom-kill'.
```

- **Root cause:** the host ran out of RAM and the kernel's OOM killer terminated the largest VM (VMID 100, Ubuntu-Wazuh), which looks like a reboot from inside the guest. The VMs were configured for 14 GB, but `free -h` showed only **7.6 GiB** total on the host.
- **Why the host had 7.6 GiB:** the ThinkCentre has two 8 GB sticks, but only one was in use. `dmidecode -t 19` reported an 8 GB range, so the BIOS itself was only mapping 8 GB. After reseating the memory, `free -h` showed 15 GiB.
- **Fix:** reseated the RAM, then applied the memory budget in [02](02-hardware-and-memory.md). With all four VMs running: 15 GiB total, 9.9 GiB used, 5.6 GiB available, swap unused.
- **Lesson:** verify the actual numbers (`free -h`, `lsmem`, `dmidecode`) before tuning anything. I had budgeted against 16 GB that the host was not actually using.

## 6. Memory budget missed the host's own overhead

- **Symptom:** an early plan said four VMs totalling 17 GB "fit" on 16 GB.
- **Root cause:** it ignored Proxmox's own usage (about 1.5 to 2 GB) and ZFS/page-cache.
- **Fix:** budget VMs to roughly 14 GB on a 16 GB host and keep swap available.
- **Lesson:** capacity planning includes the hypervisor.

## 7. Wazuh install fails or leaves no services

- **Symptom:** `systemctl status wazuh-indexer` returned *service not found*.
- **Root cause:** the install ran on too little RAM (and followed an outdated 4.7 guide), so the indexer died partway through.
- **Fix:** follow the current 4.14 quickstart, give the VM 8 GB and 4 cores, run `wazuh-install.sh -u` to clean a failed attempt, and set `vm.max_map_count=262144`.
- **Lesson:** read the current vendor requirements, not an old tutorial.

## 8. Root disk only half the VM's size

- **Symptom:** `df -h /` showed 29 GB on a 60 GB virtual disk.
- **Root cause:** Ubuntu's default LVM layout leaves the rest of the volume group unallocated.
- **Fix:** `sudo lvextend -l +100%FREE -r /dev/mapper/ubuntu--vg-ubuntu--lv` (online, resizes the filesystem too).

## 9. Install aborts: ports 9200 and 9300 in use

- **Symptom:** the installer stopped with `Port 9200 is being used by another process`.
- **Root cause:** an orphaned indexer Java process from an earlier failed attempt was still running, even though the package had not been removed.
- **Fix:** find it with `sudo ss -tulpn | grep -E ':9200|:9300'`, stop the process, confirm the ports are free, re-run the installer. (My first attempt, `ps -pid 9200`, failed because 9200 is a port, not a PID.)

## 10. Indexer install fails within a second (in progress)

- **Symptom:** `ERROR: Wazuh indexer installation failed.` about one second after it starts, followed by repeated *package could not be removed* warnings.
- **Hypothesis:** a half-installed `wazuh-indexer` package from earlier attempts left the package manager in a bad state.
- **Next steps:** read `/var/log/wazuh-install.log`, run `dpkg --audit`, `dpkg --configure -a`, purge the leftover package and its directories, then retry with a plain `-a` (no `-o`).
- **Status:** update this entry with the root cause once confirmed.

## Habits this taught me

- Collect evidence first (logs, `free -h`, `dmidecode`) and change one thing at a time.
- Verify against current vendor documentation, and test claims before relying on them. A PHP-based pfSense config script I had drafted turned out to be unverified and wrong, so I replaced it with documented GUI steps.
- Simplify to a working baseline, snapshot it, then add complexity.
