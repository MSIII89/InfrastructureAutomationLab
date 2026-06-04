PAM stands for Pluggable Authentication Module.
The files in this folder configure PAM to rely on ldap for authentication and password control. In case the LDAP login is unsuccesful, local login is going to be attempted.

It's a rule of thumb for me to at least allow a local admin to login to the mine as a worst case fallback solution in case that the network is down.

---
DONE, all files complete
