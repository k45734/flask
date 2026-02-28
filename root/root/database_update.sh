#!/bin/sh
/usr/bin/inotifywait -m -e close_write,moved_to,create /var/local/.app | 
while read -r directory events filename; do
	if [ "$filename" = "login.db" ]; then
		mkdir -p /data/log
		cp /var/local/.app/login.db /data/login.db
	else
		echo 'not update'
	fi
	

done
