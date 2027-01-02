# Windows Shared Folder Administration

## Project Overview

This project demonstrates how to create and manage a shared folder in a Windows environment. The goal was to allow authorized employees to access and modify files over the network while preventing unauthorized access.

## Environment

- Operating System: Windows 11 Pro
- Administration Tools: PowerShell
- File System: NTFS
- Network Sharing: SMB

## Scenario

A company needs a shared folder that can be accessed by employees from different departments.

The following employees should have access:

- John
- Emily
- Sarah
- Mike

A local security group named `SharedUsers` was created to manage access for these employees.

## Configuration

### 1. Local Security Group

Created the `SharedUsers` group and added all four employees.

### 2. Shared Folder

Created the following folder:

`C:\Company\CompanyShared`

### 3. NTFS Permissions

Configured the folder with the following permissions:

| Account / Group | Permission |
|---|---|
| SharedUsers | Modify |
| Administrators | Full Control |
| SYSTEM | Full Control |

Inheritance from the parent folder was disabled.

### 4. Network Share Permissions

Created an SMB share named `CompanyShared`.

| Account / Group | Share Permission |
|---|---|
| SharedUsers | Change |
| Administrators | Full Control |

The network share can be accessed using:

`\\ComputerName\CompanyShared`

## Access Testing

Tested access using different local user accounts through the network share.

| User | Expected Result | Actual Result |
|---|---|---|
| Sarah | Allowed | Successful |
| John | Allowed | Successful |
| Mike | Allowed | Successful |
| Emily | Allowed | Successful |
| TestUser | Denied | Access Denied |

All four authorized employees successfully created test files in the shared folder.

The unauthorized TestUser account was denied access and was removed after testing.

## Skills Demonstrated

- Windows local user and group management
- NTFS permissions and access control
- SMB network share configuration
- PowerShell administration
- User access testing and troubleshooting
- Understanding the relationship between share and NTFS permissions

## Key Takeaway

This lab helped demonstrate how Windows administrators can manage shared resources securely by combining NTFS permissions with SMB share permissions and testing access using different user accounts.