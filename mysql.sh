#!/bin/bash
source ./common.sh

app_name=mysql
check_root
app_setup

dnf install mysql-server -y &>>$LOG_FILE
VALIDATE $? "Installing MySQl Server"

systemctl enable mysqld &>>$LOG_FILE
VALIDATE $? "Enabling MySQl Server"

systemctl start mysqld &>>$LOG_FILE
VALIDATE $? "Starting MySQl Server"

mysql_secure_installation --set-root-pass RoboShop@1 &>>$LOG_FILE
VALIDATE $? "Setting up Root Password"

app_restart
print_total_time