# Infrastructure Automation Lab

## Features
### Centralized authentication (LDAP)
- LDAP authentication
- Samba integration
- PAM auto-mount home directories & Shared Network Drive
- Debian client integration
### Network file sharing (Samba)
- Configure Synology Nas to accept Domain based Login
- Network File Storage
- User Profile Storage
### Automated provisioning (PXE)
- tbd
### Multi-node orchestration using Ansible

## Architecture
(Insert diagram)

## Failure Scenarios
See docs/failure-scenarios.md
- Concept Limitations
- Misconfiguration

# Lessons Learned
- LDAP replication
- User Profile Provisioning from Skeleton Folder
- File Synchronization
- DNS Configuration for PXE Provisioning
- KEEP ROOT SHELL OPEN
