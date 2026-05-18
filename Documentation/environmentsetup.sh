#! /bin/bash

#Set VPN Gateway route, requires user entry.
echo "Run as root to allow for application installation"
read -p "Enter the IP-v4 Address of the local VPN Gateway: " vpnip
[[ $vpnip =~ ^[0-2]+[0-5]+[0-5]+.[0-2]+[0-5]+[0-5]
+.[0-2][0-5]+[0-5]+.[0-2]+[0-5]+[0-5]+$ ]]
|| marker=1
if [ $marker == 1 ]; then
	echo "Wrong Format"
	echo "You entered "$vpnip
	exit 1
else
	echo "You entered "$vpnip
fi

create mount point
mkdir /mnt/uro
#Set access rights of mount point
chown marcus:marcus /mnt/uro


update apt-cache
apt update

#install desired applications
##Add Citrix install
apt install libpam-mount cifs-utils ldap-utils xrdp thunderbird firefox-esr konqueror vlc nslcd yad chromium net-tools -y

#Grab password for network drive, assuming user "marcus"
read -p "Enter the password to access the network drive" ndpwd
#mount network drive to access config files
mount -t cifs -o username=marcus //192.168.0.56/UroGF/ /mnt/uro

# create backups of config files in
#/etc/nsswitch.conf
#/etc/security/pam_mount.conf.xml
#/etc/pam.d/*

cp /etc/ldap/ldap.conf /etc/ldap/ldap.conf.bak
cp /etc/nsswitch.conf /etc/nsswitch.conf.bak
cp /etc/security/pam_mount.conf.xml /etc/security/pam_mount.conf.xml.bak
#cp /etc/pam.d/* /etc/pam.d/*.bak
#Grab all files in /etc/pam.d/ and create a backup
for file in /etc/pam.d/*;
do cp $file $file.bak;
done

##Replace config files with updated files.
cp /mnt/uro/workspace/marcus/ldap.conf /etc/ldap/ldap.conf
cp /mnt/uro/workspace/marcus/nsswitch.conf /etc/nsswitch.conf
cp /mnt/uro/workspace/marcus/pam_mount.conf.xml /etc/security/pam_mount.conf.xml
#Copy all pam.d files to their new location
for file in /mnt/uro/workspace/marcus/pam.d/*;
do cp $file /etc/pam.d/$(basename -- "$file");
done

##Instal Citrix/Epic application
dpkg -i /mnt/uro/workspace/marcus/icaclient_25.03.0.66.deb
##Install Fax Driver
#dpkg -i /mnt/uro/workspace/marcus/epson-pc-fax2-1.0.0x86_64.deb