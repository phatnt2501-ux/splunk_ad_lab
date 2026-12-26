# Run on the client. Sends ONE wrong password to 8 lab users over NTLM -> 4625 on the DC.

if ((Get-CimInstance Win32_ComputerSystem).Domain -ne "lab.local") {
    throw "Lab only: this machine is not joined to lab.local. Aborting."
}

$dc = "192.168.56.5"   # use the IP so that NTLM is used
1..8 | ForEach-Object {
    net use "\\$dc\IPC$" /user:"LAB\user$_" "Wrong-Password-123!" 2>$null
    Start-Sleep -Seconds 2
}
