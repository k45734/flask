#!/bin/sh
/usr/bin/inotifywait -m -e close_write,moved_to,create /var/local/.app/log |
while read -r directory events filename; do
        if [ "$filename" = "flask.log" ]; then
		mkdir -p /data/log
                cp /var/local/.app/log/flask.log /data/log/flask.log
	fi
done
