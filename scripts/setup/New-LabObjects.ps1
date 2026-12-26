# Run on the DC. Creates test users and one deliberately weak-configured service account.

if ((Get-CimInstance Win32_ComputerSystem).Domain -ne "lab.local") {
    throw "Lab only: this machine is not joined to lab.local. Aborting."
}

Import-Module ActiveDirectory
$pw = Read-Host "Password for the lab accounts" -AsSecureString
New-ADOrganizationalUnit -Name "LabUsers" -Path "DC=lab,DC=local"
1..8 | ForEach-Object {
    New-ADUser -Name "user$_" -SamAccountName "user$_" -Path "OU=LabUsers,DC=lab,DC=local" -AccountPassword $pw -Enabled $true
}
New-ADUser -Name "svc_sql" -SamAccountName "svc_sql" -Path "OU=LabUsers,DC=lab,DC=local" -AccountPassword $pw -Enabled $true
setspn -S MSSQLSvc/sql01.lab.local:1433 LAB\svc_sql
# Updated DCs issue AES by default; allow RC4 on THIS account only (lab)
Set-ADUser svc_sql -Replace @{"msDS-SupportedEncryptionTypes"=4}
