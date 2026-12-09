# Ticket 3 – The intern cannot see the shared folder
Student: Diana Dautkaliyeva

## 1. What was asked
> "The intern cannot open the shared folder and says the internet is broken. I checked on my machine and everything is fine. Both new computers have the problem. It was working on Friday. Please fix today, we have reporting."

## 2. What was actually needed
The message says "the internet is broken", but this is a misleading symptom. What was actually missing was the correct routing configuration (default gateway) and DNS settings. The network itself worked (the machines could see the local switch), but they didn't know how to reach the outside world. I assumed the issue was local to the two new machines based on "my machine is fine" and "both new computers have the problem".

## 3. What I did
On Linux, I checked the IP address (`ip addr`) and found it was correct, but `ping 8.8.8.8` failed. I ran `ip route` and saw the default gateway was missing. I applied a temporary fix, then found the actual cause in `/etc/netplan/01-network-manager-all.yaml` where the gateway was commented out. I fixed it and ran `sudo netplan apply`. 
On Windows, `ipconfig /all` showed an empty gateway and a localhost DNS. I used `netsh` to set a static IP, gateway, and DNS. 
Both transcripts are linked below. The **Windows (CMD)** shell made the fault slightly easier to find because `ipconfig /all` explicitly prints a blank line where the gateway should be, whereas on Linux, the absence in `ip route` is a bit more subtle.

## 4. Evidence
- `evidence/linux-before-fault.txt` – Initial ping test before breaking the VM.
- `evidence/windows-before-fault.txt` – Initial ping test before breaking the VM.
- `evidence/linux-fix.txt` – Output of the fixed routing table on Linux.
- `evidence/windows-fix.txt` – Output of the fixed network config on Windows.

## 5. What I would do differently
I wasted about 8 minutes chasing a DNS error on Linux because `ping google.com` failed. Next time, I will always check the IP routing (`ip route` or `route print`) *before* checking DNS, as a missing gateway will cause a DNS failure anyway.


