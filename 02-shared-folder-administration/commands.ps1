# Windows Shared Folder Administration
# Project 02 - PowerShell Commands

# 1. Create a local security group
New-LocalGroup -Name "SharedUsers" -Description "Authorized shared folder users"

# Add employees to the SharedUsers group
Add-LocalGroupMember -Group "SharedUsers" -Member "John"
Add-LocalGroupMember -Group "SharedUsers" -Member "Emily"
Add-LocalGroupMember -Group "SharedUsers" -Member "Sarah"
Add-LocalGroupMember -Group "SharedUsers" -Member "Mike"

# Verify group membership
Get-LocalGroupMember -Group "SharedUsers"


# 2. Create the shared folder
New-Item -Path "C:\Company\CompanyShared" -ItemType Directory


# 3. Configure NTFS permissions
# Disable inherited permissions
icacls "C:\Company\CompanyShared" /inheritance:r

# Grant Full Control to SYSTEM and Administrators
icacls "C:\Company\CompanyShared" /grant:r "SYSTEM:(OI)(CI)(F)" "Administrators:(OI)(CI)(F)"

# Grant Modify permission to SharedUsers
icacls "C:\Company\CompanyShared" /grant "SharedUsers:(OI)(CI)(M)"

# Verify NTFS permissions
icacls "C:\Company\CompanyShared"


# 4. Create the SMB network share
New-SmbShare -Name "CompanyShared" -Path "C:\Company\CompanyShared" -ChangeAccess "SharedUsers" -FullAccess "Administrators"

# Verify the network share
Get-SmbShare -Name "CompanyShared"

# Verify share permissions
Get-SmbShareAccess -Name "CompanyShared"


# 5. Test network access
# Run these commands from separate PowerShell sessions
# opened with the corresponding employee accounts.

# Sarah
New-Item "\\ComputerName\CompanyShared\Sarah-test.txt" -ItemType File

# John
New-Item "\\ComputerName\CompanyShared\John-test.txt" -ItemType File

# Mike
New-Item "\\ComputerName\CompanyShared\Mike-test.txt" -ItemType File

# Emily
New-Item "\\ComputerName\CompanyShared\Emily-test.txt" -ItemType File

# Test unauthorized access using TestUser
New-Item "\\ComputerName\CompanyShared\TestUser-test.txt" -ItemType File

# Verify files in the shared folder
Get-ChildItem "\\ComputerName\CompanyShared"

# Remove temporary test account after testing
Remove-LocalUser -Name "TestUser"