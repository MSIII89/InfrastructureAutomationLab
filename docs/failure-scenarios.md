Bottlenecks are limitations which occur based on the workload whereas concept limitations are defined by the circumstances regardless of the workload.
# Concept Limitations
Based on the architecture some inherent limitations apply because the cost of remediation is too high or structurally impossible.
- Although users are able to simultaneously login on different workstations, Mozila Firefox & Thunderbird are using files to save the current use state. These files are session locked and as such users can only use the Mozila product on one workstation at a time. Because this limitation applies to the webbrowser and the email client and these capabilities are central to the office use case they effectively prevent multi logins.
- This can be solved by offering remote desktop sessions and have the workstations be terminals to access these sessions.
- A remote desktop server was out of scope of this network due to budget restrictions in the form of "We use what we have".
## ISP Connection
The network speed and bandwidth of the Internet Service Provider's (ISP) connection limits the access speed to the network drive.
- Furthermore the ISP WAN IP assignment requires network's IPs to be adjusted from time to time, either automatically or manually. This can lead to interruptions in connectivity.
## Bottlenecks
The access speed of the network drive is limited by the file server's ability to serve.
- It would be prudent to seperate storage of user profiles and network drives on separate machines.
- Further compartmentalization may be required based on the workload.
- Departmentalization based on organization structure would be the obvious first step in doing so, due to contextual proximity. This may be further specified by operational requirements.
- A load balancing server may be overkill because the associated cost can simply be avoided by strategical planning.
## Limiting Growth Factors
The central aspects of the network are the LDAP authentication and the central file storage.
The LDAP is replicated to a local machine and information is made available by a local file server.
- This promotes scalability, adaptability and failure isolation.

# Configuration insufficencies
The following configurations "work", just not smoothly.
## LDAP: No password replication
"rreplicator" must spcifically be allowed to copy passwords.
## LightDM: user login fails
Login should check "cn" instead of "uid"
## rsync: Synchronization of "ToDo" Folders
ToDo Folder would not have "deleted files" removed in the remote counter part.
## Samba: user drive mount fails
pmvarrun sets a variable which checks for existing mount. this needs to be updated to prevent a missed check that reads "drive mounted"when it actually isn't mounted.