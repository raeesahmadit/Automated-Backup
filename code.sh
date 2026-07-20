#!/bin/bash

echo "======================================================="
echo "                 Automation Backup"
echo "======================================================="

dir="/home/ibtu/Desktop/Server-Health-Monitor"   #target girectory
backup_dir="./backup"
log_files="./logs/backup.log"
days=30
tim=$(date "+%d-%m-%Y %I:%M:%S-%p")
f_date=$(date "+%F")
back_name="backup-$f_date.tar.gz"


#MAKE FOLDERS 
mkdir -p "$backup_dir"    #-p make folder is not present and dont show error if already present
mkdir -p "$(dirname "$log_files")"     #dirname: only give the path of given file name 

#CREATE BACKUP
tar -czvf "$backup_dir/$back_name" "$dir"   #c= create archiev, z= compress using gzip,  f= specift archiev name v=verbose output

#CHECK SUCCESS
if [[ $? -eq 0 ]] 
then 
	echo -e "\n[$tim]- Backup Succcessfully Created!" | tee --append $log_files
else
	echo "[$tim]- Backup Failed!!" | tee --append $log_files
fi

#DELETE OLD BACKUPS
find "$backup_dir" -name "*tar.gz" -type f -mtime +$days -delete | tee --append $log_files


#SEND COPY TO ANOTHER SERVER
rsync -zapv $backup_dir/$backname ibcent@192.168.1.65:/home/ibcent/Desktop/backups/
