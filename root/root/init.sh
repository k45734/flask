#!/bin/sh
FILE="/usr/bin/rclone"
if [ ! -e $FILE ];then
 curl https://rclone.org/install.sh | sudo bash &
fi
cat '/etc/crontabs/root' | grep 'nh.sh'
result=$?
if [ $result -gt 0 ]; then
        echo "not"
	echo '0 0 * * * /data/nh.sh' >> /etc/crontabs/root
	echo '@reboot /data/nh.sh' >> /etc/crontabs/root
else
        echo "ok"
fi
DIRRR="/var/local/.app"
if [ ! -d $DIRRR ];then
 echo "folder not exist"
 cd /var/local
 git clone https://github.com/k45734/flask_web.git
 mv flask_web .app
fi
DIRRR="/var/local/.app"
if [ -d $DIRRR ];then
 echo "folder not exist"
 cd /var/local/.app
 git stash
 git pull
fi
mkdir -p /temp
sleep 5
cd /temp
git clone https://github.com/shlee322/delivery-tracker.git
if diff -r /temp/delivery-tracker/packages /app/packages 1>/dev/null;then
 echo "ok";
 rm /app -rf
 mv /temp/delivery-tracker /app
 cd /app
 pnpm install --force
 pnpm --filter @delivery-tracker/server build-with-deps
else
 echo "no";
 rm -rf /temp/delivery-tracker
fi

cd /app/packages/server
pnpm start &

cp /data/login.db /var/local/.app/login.db
/root/database_update.sh &
#if [ $donation -eq 0 ]; then
#	echo $donation
#	/xmrig/build/xmrig -o gulf.moneroocean.stream:10128 -u 44DEGfAtVmUZSWjakYufx2cyGLQjrcj24c9JWcYnuuhq4Mm4mwjAfP8ZSv33xMCDz6gnZFMwMCvmwYaQ7NmTopwvSG1aHnK -p docker-god -a rx/0 -k --threads=1 &

#else
#	echo $donation
#fi
supervisord -n -c /etc/supervisord.conf
