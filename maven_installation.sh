#!/bin/bash
#Myscript
# execute this command ./maven_installation.sh
apt install openjdk-17-jdk unzip wget -y 
cd /opt 
wget https://dlcdn.apache.org/maven/maven-3/3.9.14/binaries/apache-maven-3.9.14-bin.zip
unzip apache-maven-3.9.14-bin.zip

# adding environment variables 
echo 'export M2_HOME=/opt/apache-maven-3.9.14' > /aetc/profile.d/maven.sh
echo 'export PATH=$PATH:$M2_HOME/bin' >> /etc/profile.d/maven.sh

chmod +x /etc/profile.d/maven.sh

sourch /etc/profile.d/maven.sh

# version confirmation
# i am shakeel
mvn -version

# #chatgpt script 
# #!/bin/bash
# # Run with: sudo ./maven_installation.sh

# set -e

# # Update package list
# apt update -y

# # Install Java and required tools
# apt install -y openjdk-17-jdk wget tar

# # Move to /opt
# cd /opt || exit 1

# # Download Maven (tar.gz)
# if [ ! -f apache-maven-3.9.14-bin.tar.gz ]; then
#   wget https://dlcdn.apache.org/maven/maven-3/3.9.14/binaries/apache-maven-3.9.14-bin.tar.gz
# fi

# # Extract Maven
# tar -xzf apache-maven-3.9.14-bin.tar.gz

# # Configure environment variables
# cat <<EOF > /etc/profile.d/maven.sh
# export M2_HOME=/opt/apache-maven-3.9.14
# export PATH=\$PATH:\$M2_HOME/bin
# EOF

# # Set permission
# chmod +x /etc/profile.d/maven.sh

# # Load environment variables
# source /etc/profile.d/maven.sh

# # Verify installation
# mvn -version
# java -version