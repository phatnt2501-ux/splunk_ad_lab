# Run on the DC as Domain Admin. Creates a fake backdoor account, then cleans up.

if ((Get-CimInstance Win32_ComputerSystem).Domain -ne "lab.local") {
    throw "Lab only: this machine is not joined to lab.local. Aborting."
}

Import-Module ActiveDirectory
$pw = Read-Host "Password for backdoor test account" -AsSecureString
New-ADUser -Name "backdoor_test" -SamAccountName "backdoor_test" -AccountPassword $pw -Enabled $true
Add-ADGroupMember -Identity "Domain Admins" -Members "backdoor_test"
Read-Host "Check the alerts in Splunk, then press Enter to clean up"
Remove-ADGroupMember -Identity "Domain Admins" -Members "backdoor_test" -Confirm:$false
Remove-ADUser -Identity "backdoor_test" -Confirm:$false
