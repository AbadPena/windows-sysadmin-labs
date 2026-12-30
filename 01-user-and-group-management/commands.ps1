# Windows User and Group Management
# Lab 01 - PowerShell Command Reference

# 1. Create departmental security groups
New-LocalGroup -Name "Developers"
New-LocalGroup -Name "HR"
New-LocalGroup -Name "IT"
New-LocalGroup -Name "Management"

# 2. Create local user accounts
New-LocalUser -Name "John" -Description "Developer"
New-LocalUser -Name "Emily" -Description "Developer"
New-LocalUser -Name "Sarah" -Description "HR Employee"
New-LocalUser -Name "Mike" -Description "IT Employee"

# 3. Add users to their departmental groups
Add-LocalGroupMember -Group "Developers" -Member "John"
Add-LocalGroupMember -Group "Developers" -Member "Emily"
Add-LocalGroupMember -Group "HR" -Member "Sarah"
Add-LocalGroupMember -Group "IT" -Member "Mike"

# 4. Create departmental folders
New-Item -Path "C:\Company" -ItemType Directory
New-Item -Path "C:\Company\Developers" -ItemType Directory
New-Item -Path "C:\Company\HR" -ItemType Directory
New-Item -Path "C:\Company\IT" -ItemType Directory
New-Item -Path "C:\Company\Management" -ItemType Directory

# 5. Configure Developers folder permissions
$path = "C:\Company\Developers"
icacls $path /inheritance:r
icacls $path /grant:r "BUILTIN\Administrators:(OI)(CI)F"
icacls $path /grant:r "NT AUTHORITY\SYSTEM:(OI)(CI)F"
icacls $path /grant:r "$($env:COMPUTERNAME)\Developers:(OI)(CI)M"

# 6. Configure remaining departmental folders
$departments = @("HR", "IT", "Management")

foreach ($department in $departments) {
    $path = "C:\Company\$department"
    icacls $path /inheritance:r
    icacls $path /grant:r "BUILTIN\Administrators:(OI)(CI)F"
    icacls $path /grant:r "NT AUTHORITY\SYSTEM:(OI)(CI)F"
    icacls $path /grant:r "$($env:COMPUTERNAME)\${department}:(OI)(CI)M"
}

# 7. Verify group membership
Get-LocalGroupMember -Group "Developers"
Get-LocalGroupMember -Group "HR"
Get-LocalGroupMember -Group "IT"

# 8. Verify NTFS permissions
icacls "C:\Company\Developers"
icacls "C:\Company\HR"
icacls "C:\Company\IT"
icacls "C:\Company\Management"

# 9. Test user identity after using runas
whoami

# 10. Test authorized and unauthorized access
New-Item "C:\Company\Developers\test-file.txt" -ItemType File
New-Item "C:\Company\HR\test-file.txt" -ItemType File