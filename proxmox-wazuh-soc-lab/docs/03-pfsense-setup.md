# 03 pfSense setup (flat network)

pfSense CE 2.8.1 with two NICs: `vtnet0` (WAN, `vmbr0`) and `vtnet1` (LAN, `vmbr2`).

## 1. Console: assign interfaces and set the LAN

```text
Option 1 (Assign Interfaces):  WAN -> vtnet0   LAN -> vtnet1   VLANs: No
Option 2 (Set interface IP):   LAN  10.10.10.1 / 24, no upstream gateway
                               DHCP on LAN: yes, range 10.10.10.50 - 10.10.10.150
                               Revert to HTTP: yes (GUI at http://10.10.10.1)
```

## 2. Reach the GUI

pfSense has no desktop. Put a VM with a browser on the LAN bridge (Kali works), take a DHCP lease, and browse to `http://10.10.10.1`. Change the default credentials immediately.

## 3. Fix the two settings that break internet

pfSense sits behind a home router, so its WAN has a private address.

1. **Interfaces > WAN:** untick *Block private networks and loopback addresses* and *Block bogon networks*. Save and apply.
2. **System > Routing > Gateways:** set *Default gateway IPv4* to `WAN_DHCP` instead of Automatic. Save and apply.

## 4. Verify, then reboot-test

From a LAN VM:

```bash
ping -c3 10.10.10.1     # gateway
ping -c3 8.8.8.8        # internet
```

On the pfSense console (option 8): `netstat -rn | grep default` must show `default 192.168.2.1`.

Then reboot pfSense and test again. A foundation that survives a reboot is the point.

## 5. Static addresses

Ubuntu gets a fixed IP so agents always find the SIEM. See [configs/ubuntu/netplan-example.yaml](../configs/ubuntu/netplan-example.yaml). Snapshot every VM as `network-ready` once this works.
