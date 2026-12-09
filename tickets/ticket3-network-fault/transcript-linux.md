# Linux Diagnostic Transcript

| Command | Expected | Got | Concluded |
| :--- | :--- | :--- | :--- |
| `ip addr` | An address in 192.168.1.x | yes, 192.168.1.15/24 | Interface is up and DHCP answered. Layer 1 and 2 are fine. |
| `ping -c 4 google.com` | Reply | Temporary failure in name resolution | **Dead end:** The error mentions DNS, but I need to check routing first to rule out IP issues. |
| `sudo systemctl restart systemd-resolved` | DNS fixed | (no output) | **Dead end:** DNS restarted, but `ping 8.8.8.8` still fails. The issue is not DNS. |
| `ping -c 4 8.8.8.8` | Reply | 100% packet loss | Nothing leaves the gateway. The issue is routing. |
| `ip route` | default via 192.168.1.1 | (no default route shown) | There it is. The default route is missing. The machine doesn't know where to send outside traffic. |
| `sudo ip route add default via 192.168.1.1` | Command executes | (no output) | **Temporary fix applied.** Let's test connectivity. |
| `ping -c 4 8.8.8.8` | Reply | Reply, 12 ms | Internet works now. But this will not survive a reboot. |
| `ls /etc/netplan/` | A .yaml file | 01-network-manager-all.yaml | Found the config file. |
| `cat /etc/netplan/01-network-manager-all.yaml` | Network config with gateway | Routes are commented out | **Actual cause found.** The gateway was manually commented out in the config. |
| `sudo nano /etc/netplan/01-network-manager-all.yaml` | - | (Edited file to uncomment gateway) | Uncommented the `via: 192.168.1.1` line. |
| `sudo netplan apply` | Command executes | (no output) | Applied the permanent fix. |
| `ping -c 4 google.com` | Reply | Reply, 15 ms | Fixed and DNS resolves. This will survive a reboot. |

