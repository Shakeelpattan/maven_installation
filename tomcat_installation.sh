#!/bin/bash
# my script // Run this with sudo ./tomcat_installation.sh
set -e 
# Update the package list 
apt update -y
# Install the package list 
apt install openjdk-17-jdk wget tar tree -y

# switch to /opt to download the package
cd /opt || exit 1

# Downloading tomcat from offical website
if [ ! -f apache-tomcat-9.0.116.tar.gz ]; then
wget https://dlcdn.apache.org/tomcat/tomcat-9/v9.0.116/bin/apache-tomcat-9.0.116.tar.gz
fi 

# Extract the package
tar -xzf apache-tomcat-9.0.116.tar.gz
mv apache-tomcat-9.0.116 tomcat 

cd tomcat/bin
./startup.sh