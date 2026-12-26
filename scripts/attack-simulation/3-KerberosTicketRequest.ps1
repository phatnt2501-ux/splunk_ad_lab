# Run on the client as a domain user. Only requests the ticket (no cracking) -> 4769 with 0x17.

if ((Get-CimInstance Win32_ComputerSystem).Domain -ne "lab.local") {
    throw "Lab only: this machine is not joined to lab.local. Aborting."
}

klist purge
Add-Type -AssemblyName System.IdentityModel
New-Object System.IdentityModel.Tokens.KerberosRequestorSecurityToken -ArgumentList "MSSQLSvc/sql01.lab.local:1433" | Out-Null
klist
