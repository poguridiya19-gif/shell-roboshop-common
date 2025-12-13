#!/bin/bash
source ./common.sh


check_root


dnf install mysql-server -y &>>$LOG_FILE
VALIDATE $? "Installing MySQl Server"

systemctl enable mysqld &>>$LOG_FILE
VALIDATE $? "Enabling MySQl Server"

systemctl start mysqld &>>$LOG_FILE
VALIDATE $? "Starting MySQl Server"

mysql_secure_installation --set-root-pass RoboShop@1 &>>$LOG_FILE
VALIDATE $? "Setting up Root Password"


print_total_time