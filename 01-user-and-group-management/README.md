\# Windows User and Group Management



\## Project Overview



This project simulates a small company's Windows user and access management environment. The goal was to create local user accounts, organize employees into security groups, configure NTFS folder permissions, and verify that users could only access their assigned departmental folders.



\## Environment



\- \*\*Operating System:\*\* Windows 11 Pro

\- \*\*Virtualization:\*\* Parallels Desktop

\- \*\*Shell:\*\* Windows PowerShell

\- \*\*Tools:\*\* Local Users and Groups PowerShell module, `icacls`, `runas`



\## Business Scenario



A company has four departments:



\- Developers

\- Human Resources (HR)

\- Information Technology (IT)

\- Management



Each employee should have access to their department's folder, while unauthorized access should be denied.



\## User Accounts and Group Membership



| User | Department | Security Group |

|---|---|---|

| John | Developers | Developers |

| Emily | Developers | Developers |

| Sarah | HR | HR |

| Mike | IT | IT |



Created four local security groups:



\- Developers

\- HR

\- IT

\- Management



\## Folder Structure



```text

C:\\Company

├── Developers

├── HR

├── IT

└── Management

```



\## NTFS Permissions



Configured permissions using `icacls`.



| Account | Permission |

|---|---|

| Department security group | Modify |

| Administrators | Full Control |

| SYSTEM | Full Control |



Inheritance was disabled on each departmental folder so that access could be explicitly controlled.



\## Access Control Testing



Tested access by launching PowerShell under individual employee accounts using `runas`.



| Employee | Authorized Access | Unauthorized Access | Result |

|---|---|---|---|

| Sarah | HR | Developers | Passed |

| John | Developers | HR | Passed |

| Mike | IT | HR | Passed |

| Emily | Developers | HR | Passed |



All authorized access tests succeeded, and all unauthorized access tests returned Access Denied.



\## Skills Demonstrated



\- Windows local user administration

\- Security group management

\- PowerShell commands

\- NTFS permissions and access control

\- `icacls` permission management

\- User-context testing with `runas`

\- Access troubleshooting and verification



\## Key Takeaways



This lab provided hands-on experience managing Windows local accounts, security groups, and NTFS permissions. It also demonstrated how to validate access controls by testing with different user accounts rather than relying only on permission listings.

