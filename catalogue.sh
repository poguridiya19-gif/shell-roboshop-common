#!/bin/bash

source ./common.sh
check_root

app_name=catalogue
$MONGODB_HOST

app_setup
nodejs_setup
systemd_setup

cp $SCRIPT_DIR/mongo.repo /etc/yum.repos.d/mongo.repo
VALIDATE $? "copy mongo repo"

dnf install mongodb-mongosh -y &>>$LOG_FILE
VALIDATE $? "install mongo client"

INDEX=$(mongosh mongodb.poguri.fun --quiet --eval "db.get Mongo().get Db names(). index of ('catalogue')")
if [ $? -le 0 ]; then
   mongosh --host $MONGODB_HOST </app/db/master-data.js &>>$LOG_FILE
   VALIDATE $? "load catalogue products"
else
   echo -e "Catalogue products already exist ... $Y SKIPPING $N"
fi

print_total_time
