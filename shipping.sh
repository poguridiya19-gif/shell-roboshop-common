#!/bin/bash

source ./common.sh
app_name=shipping
check_root
app_setup
java_setup
systemd_setup

dnf install mysql -y &>>$LOG_FILE
VALIDATE $? "Installing mysql"

mysql -h $MYSQL_HOST -uroot -proboshop@1 -e "use cities" &>>$LOG_FILE
if [$? -ne 0]; then
   mysql -h <MYSQL-SERVER-IPADDRESS> -uroot -pRoboShop@1 < /app/db/schema.sql &>>$LOG_FILE
   VALIDATE $? "Loading schema"

   mysql -h <MYSQL-SERVER-IPADDRESS> -uroot -pRoboShop@1 < /app/db/app-user.sql &>>$LOG_FILE
   VALIDATE $? "loading app user"

   mysql -h <MYSQL-SERVER-IPADDRESS> -uroot -pRoboShop@1 < /app/db/master-data.sql &>>$LOG_FILE
   VALIDATE $? "loading master data"
else
    echo -e "Shipping data already loaded... $Y SKIPPING $N"
fi
app_restart
print_total_time
