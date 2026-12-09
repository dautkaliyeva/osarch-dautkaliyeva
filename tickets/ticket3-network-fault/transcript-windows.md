# Windows Diagnostic Transcript

| Command | Expected | Got | Concluded |
| :--- | :--- | :--- | :--- |
| `ipconfig /all` | IP, Gateway, DNS | IP: 192.168.1.20, Gateway: blank, DNS: 127.0.0.1 | The machine has an IP, but the default gateway is empty and DNS points to localhost. |
| `ping 8.8.8.8` | Reply | Request timed out | No internet access. |
| `ping 192.168.1.1` | Reply | Destination host unreachable | **Dead end:** Cannot even reach the local router. The interface itself is misconfigured. |
| `route print` | Default route 0.0.0.0 | No default route listed | Confirmed: the gateway is missing. |
| `ping google.com` | Reply | Ping request could not find host | **Dead end:** DNS is failing too, but I need to fix the gateway first. |
| `netsh interface ip set address name="Ethernet" static 192.168.1.20 255.255.255.0 192.168.1.1` | Command executes | (no output) | **Temporary fix applied.** Manually set the gateway. |
| `ping 8.8.8.8` | Reply | Reply from 8.8.8.8: bytes=32 time=14ms | IP routing works now. |
| `netsh interface ip set dns name="Ethernet" static 8.8.8.8` | Command executes | (no output) | Fixed the DNS server as well. |
| `ping google.com` | Reply | Reply from 142.250.x.x: bytes=32 time=18ms | Fixed. But I need to make sure this persists after a reboot. |
| `netsh interface ip show config` | Config saved | Configuration for interface "Ethernet" | The settings are now written to the registry and will survive a reboot. |
