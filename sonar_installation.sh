#!/bin/bash
set -e 
# update and package installation
apt update -y 
apt install openjdk-17-jdk tar tree wget unzip -y  # To run sonarqube we need java 17 version 
# switch to /opt to download the package
cd /opt || exit 1
# downloding sonarqube for official documentation
wget https://binaries.sonarsource.com/Distribution/sonarqube/sonarqube-10.7.0.96327.zip
# unzipping the package
unzip sonarqube-10.7.0.96327.zip
mv sonarqube-10.7.0.96327 sonarqube
# now creating user to add sonarqube execution
useradd -m sonar
echo "sonar:sonar123" | chpasswd
usermod -aG sudo sonar
chown -R sonar:sonar /opt/sonarqube

# Switch to sonar user
su - sonar
cd /opt/sonarqube/bin/linux-x86-64/

sh sonar.sh start
sh sonar.sh status


# chatgpt given 
# #!/bin/bash
# set -e

# # Ensure root
# [ "$(id -u)" -ne 0 ] && echo "Run as root" && exit 1

# # Variables
# SONAR_VERSION="10.7.0.96327"
# SONAR_ZIP="sonarqube-${SONAR_VERSION}.zip"
# SONAR_DIR="/opt/sonarqube"
# SONAR_USER="sonar"

# # Update and install dependencies
# apt update -y
# apt install openjdk-17-jdk tar tree wget unzip -y

# # Create user if not exists
# if ! id "$SONAR_USER" &>/dev/null; then
#     useradd -m -s /bin/bash "$SONAR_USER"
# fi

# # Download only if not present
# cd /opt
# if [ ! -f "$SONAR_ZIP" ]; then
#     wget https://binaries.sonarsource.com/Distribution/sonarqube/$SONAR_ZIP
# fi

# # Extract only if not already extracted
# if [ ! -d "$SONAR_DIR" ]; then
#     unzip "$SONAR_ZIP"
#     mv "sonarqube-${SONAR_VERSION}" "$SONAR_DIR"
# fi

# # Set ownership
# chown -R "$SONAR_USER:$SONAR_USER" "$SONAR_DIR"