# Lab 7 — CLI dojo
Pair: Solo work · Driver: Dautkaliyeva Diana · Machine: lab02-windows · Date: 04.12.2026

**Note regarding the Administrator window:** In this virtual machine, User Account Control (UAC) is disabled by default. Therefore, all Command Prompt windows open with Administrator privileges. However, following the lab rules, absolutely NO graphical interface (Settings, Control Panel, File Explorer, etc.) was used. All tasks were solved using only CLI commands in the terminal.

## What I did

| # | Challenge | Command | Time |
|---|-----------|---------|------|
| 1 | Print the current folder | `cd` | 09:03 PM |
| 2 | Create C:\dojo\a\b\c | `mkdir C:\dojo\a\b\c` | 09:03 PM |
| 3 | Write today's date to info.txt | `date /t > C:\dojo\info.txt` | 09:04 PM |
| 4 | Append PC name and print | `echo %COMPUTERNAME% >> C:\dojo\info.txt` <br> `type C:\dojo\info.txt` | 09:05 PM |
| 5 | Home folder and PC name | `echo %USERPROFILE%` <br> `echo %COMPUTERNAME%` | 09:06 PM |
| 6 | .exe starting with "net" | `dir C:\Windows\System32\net*.exe` | 09:06 PM |
| 7 | Count .dll in System32 | `dir C:\Windows\System32\*.dll /b \| find /c /v ""` | 09:07 PM |
| 8 | IPv4 and default gateway | `ipconfig \| findstr /i "IPv4 Gateway"` | 09:08 PM |
| 9 | MAC address | `getmac` | 09:08 PM |
| 10 | Ping gateway twice | `ping -n 2 192.168.64.4` | 09:09 PM |
| 11 | Ubuntu IP and DNS | `nslookup ubuntu.com` | 09:09 PM |
| 12 | Route to 8.8.8.8 no lookup | `tracert -d 8.8.8.8` | 09:11 PM |
| 13 | PID on port 135 | `netstat -ano \| findstr :135` | 09:11 PM |
| 14 | PID to program name | `tasklist /FI "PID eq 884"` | 09:12 PM |
| 15 | Start Notepad, end it | `start notepad` <br> `taskkill /IM notepad.exe /F` | 09:13 PM |
| 16 | svchost with services | `tasklist /svc /FI "IMAGENAME eq svchost.exe"` | 09:14 PM |
| 17 | Logs changed last 7 days | `forfiles /p C:\Windows\Logs /s /d -7` | 09:15 PM |
| 18 | Last boot time | `systeminfo \| findstr /C:"System Boot Time"` | 09:16 PM |
| 19 | Robocopy skip txt | `robocopy C:\dojo C:\dojo-copy /E /XF *.txt /LOG:C:\dojo\evidence\robocopy.log` | 09:17 PM |
| 20 | SFC check only | `sfc /verifyonly` | 09:18 PM |

### Read the help
- 17: `forfiles /?` — the switch that selects by date was `/d -7`
- 19: `robocopy /?` — the switches were `/E`, `/XF *.txt`, `/LOG`

## Result
All 20 challenges were completed successfully using the Command Prompt. The working directory `C:\dojo` was established, network information (IP, MAC, routes) was retrieved, processes (PID, svchost) were inspected, and system files were verified using SFC. The evidence file containing the output of the five hardest challenges was successfully generated.

## What did not work the first time
When trying to exclude text files using Robocopy (Task 19), I wrote `/XF*.txt` without a space. The system returned an "Invalid Parameter" error. I checked the `robocopy /?` help output, realized that switches and their arguments need spaces, and corrected the command to `/XF *.txt`.

## Evidence
- [output-for-five-hardest.txt](output-for-five-hardest.txt) — Contains the exact output of the five hardest challenges (7, 12, 13, 17, 19) proving the commands worked as requested.
