# Run as Administrator on the DC (English Windows)

if ((Get-CimInstance Win32_ComputerSystem).Domain -ne "lab.local") {
    throw "Lab only: this machine is not joined to lab.local. Aborting."
}

$subs = "Logon","Account Lockout","Kerberos Authentication Service",
        "Kerberos Service Ticket Operations","Credential Validation",
        "User Account Management","Security Group Management"
foreach ($s in $subs) { auditpol /set /subcategory:"$s" /success:enable /failure:enable }
auditpol /get /category:*
