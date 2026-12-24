# Lab 09 — PowerShell Help Scavenger Hunt
Name:Dautkaliyeva Diana
### Q1 — stop a service
**Answer:** `Stop-Service`; parameter `-Force` stops the service even when other services depend on it.
**Path:** Get-Command *service* → Get-Help Stop-Service -Examples → Get-Help Stop-Service -Parameter Force

### Q2 — list folder contents
**Answer:** `Get-ChildItem`; parameter `-Recurse` makes it list contents of every subfolder.
**Path:** Get-Command dir → Get-Help Get-ChildItem -Examples → Get-Help Get-ChildItem -Parameter Recurse

### Q3 — show hidden files
**Answer:** `-Force` shows hidden items. There is more than one way: `-Hidden` shows hidden items only, and `-Attributes Hidden` can also be used.
**Path:** Get-Help Get-ChildItem -Parameter Force → Get-Help Get-ChildItem -Parameter Hidden

### Q4 — 20 newest System events
**Answer:** `Get-WinEvent -LogName System -MaxEvents 20`
**Path:** Get-Help Get-WinEvent -Examples

### Q5 — Get-Process -Name wildcards
**Answer:** Yes, wildcards such as `svc*` are accepted. The help says: "commas and use wildcard characters. Using the `-Name` parameter is optional."
**Path:** Get-Help Get-Process -Parameter Name

### Q6 — gci aliases
**Answer:** `gci` is an alias for `Get-ChildItem`. Other aliases on this machine: `dir`, `ls`.
**Path:** Get-Alias gci → Get-Alias -Definition Get-ChildItem

### Q7 — cmdlets with noun Item
**Answer:** `Clear-Item, Copy-Item, Get-Item, Invoke-Item, Move-Item, New-Item, Remove-Item, Rename-Item, Set-Item`. Total count on this machine: `9`.
**Path:** Get-Command -Noun Item

### Q8 — approved verb for creating a user
**Answer:** The verb should be `New`, not `Create`. Approved verbs are listed by `Get-Verb` and explained in `about_Approved_Verbs`.
**Path:** Get-Verb → Get-Help about_Approved_Verbs

### Q9 — process memory properties
**Answer:** `WorkingSet64` (WorkingSet), `PrivateMemorySize64`, `VirtualMemorySize64`, `PagedMemorySize64`, `PeakWorkingSet64`.
**Path:** Get-Process | Get-Member

### Q10 — Get-Service return type
**Answer:** `System.ServiceProcess.ServiceController`
**Path:** Get-Service | Get-Member

### Q11 — comparison operators
**Answer:** Topic `about_Comparison_Operators`; case-sensitive equality operator is `-ceq`.
**Path:** Get-Help about_Comparison_Operators

### Q12 — test TCP port 443
**Answer:** `Test-Connection -TargetName example.com -TcpPort 443` (also possible: `Test-NetConnection example.com -Port 443`).
**Path:** Get-Command *connection* → Get-Help Test-Connection -Parameter TcpPort → Get-Help Test-Connection -Examples

### Q13 — -WhatIf
**Answer:** `-WhatIf` simulates the command and shows what would happen without actually executing it. Explained once for all commands in `about_CommonParameters`.
**Path:** Get-Help Stop-Service -Parameter WhatIf → Get-Help about_CommonParameters

### Q14 — export to CSV without overwrite
**Answer:** `Export-Csv`; parameter `-NoClobber`.
**Path:** Get-Command *csv* → Get-Help Export-Csv -Full → Get-Help Export-Csv -Parameter NoClobber

### Q15 — execution policy
**Answer:** Current policy on this machine: `RemoteSigned`. Changed by `Set-ExecutionPolicy`; `-Scope CurrentUser` changes it only for the current user.
**Path:** Get-ExecutionPolicy -List → Get-Command *executionpolicy* → Get-Help Set-ExecutionPolicy -Parameter Scope

## CMD equivalents (Q1, Q2, Q3)

### Q1 in CMD
- **CMD command:** `sc stop <service>` (help read: `sc stop /?`, `net help stop`)
- **What could not be found:** `sc stop` help has no option to force-stop dependent services like PowerShell's `-Force`; dependencies must be checked manually (`sc qc`, `sc enumdepend`).

### Q2 in CMD
- **CMD command:** `dir`
- **Help read:** `dir /?`
- **Finding:** `dir /s` lists contents including all subfolders (equivalent to `-Recurse`).

### Q3 in CMD
- **CMD command:** `dir /a` (or `dir /a:h` for hidden only)
- **Help read:** `dir /?`
- **What could not be found:** There is no object-property equivalent of `-Force`, and CMD help is plain text with no worked examples.

## Closing paragraph: which help system was harder and why

CMD's help was noticeably harder to use than PowerShell 7's help. When I did not know a command name, PowerShell let me discover it with `Get-Command -Noun Item` or `Get-Command *service*`, whereas `help` in CMD only listed built-in commands and gave no way to search by verb or noun. Checking what a command returns was also much clearer in PowerShell: `Get-Service | Get-Member` immediately showed the `System.ServiceProcess.ServiceController` type and its properties, while CMD only returns unstructured text and offers no `Get-Member` equivalent. PowerShell help also included worked `-Examples` and parameter-level pages such as `Get-Help Stop-Service -Parameter Force`, which I had to reach with `-Full` or `-Parameter` for details like `Export-Csv -NoClobber`. In CMD, `dir /?` and `sc stop /?` were inconsistent walls of text with no examples, and some capabilities simply did not exist (for example, `sc stop` has no option to force-stop dependent services). Overall, PowerShell's discovery and object-inspection help made finding and verifying answers much more reliable than CMD's one-level text help.
