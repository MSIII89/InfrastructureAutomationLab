# Edit this file to introduce tasks to be run by cron.
# 
# Each task to run has to be defined through a single line
# indicating with different fields when the task will be run
# and what command to run for the task
# 
# To define the time you can provide concrete values for
# minute (m), hour (h), day of month (dom), month (mon),
# and day of week (dow) or use '*' in these fields (for 'any').
# 
# Notice that tasks will be started based on the cron's system
# daemon's notion of time and timezones.
# 
# Output of the crontab jobs (including errors) is sent through
# email to the user the crontab file belongs to (unless redirected).
# 
# For example, you can run a backup of all your user accounts
# at 5 a.m every week with:
# 0 5 * * 1 tar -zcf /var/backups/home.tgz /home/
# 
# For more information see the manual pages of crontab(5) and cron(8)
# 
# m h  dom mon dow   command

#Synchronize From SS==>GF Every Monday,Tuesday,Thursday NIGHT (After end of business day)
0 19 * * 1,2,4 rsync -arz /mnt/profile-ss/ /mnt/profile-gf/
0 23 * * 1,2,4 rsync -arz "/mnt/uro-ss/Urology/" /mnt/uro-gf/Urology/
#0 23 * * 1,2,4 rsync -arz "/mnt/uro-ss/Saratoga Urology/" /mnt/uro-gf/SaratogaUro/
#0 2 * * 2,3,5 rsync -arz "/mnt/ssDrSolgaPersonal" /mnt/gfDrSolgaPersonal/

#Synchronize From GF==>SS Every Wednesday,Friday NIGHT (After end of business day)
0 19 * * 3,5 rsync -arz /mnt/profile-gf/ /mnt/profile-ss/
0 23 * * 3,5 rsync -arz /mnt/uro-gf/Urology/ "/mnt/uro-ss/Urology/"
#0 23 * * 3,5 rsync -arz /mnt/uro-gf/SaratogaUro/ "/mnt/uro-ss/Saratoga Urology/"
#0 2 * * * rsync -arz /mnt/gfDrSolgaPersonal/ "/mnt/ssDrSolgaPersonal/"