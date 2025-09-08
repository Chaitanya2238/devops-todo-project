#!/bin/bash

# Script to automate Jenkins configuration
# This script installs necessary Jenkins plugins and creates credentials

# Ensure Jenkins CLI is available
if [ ! -f jenkins-cli.jar ]; then
    echo "Downloading Jenkins CLI..."
    wget http://localhost:8080/jnlpJars/jenkins-cli.jar
fi

# Get the initial admin password
JENKINS_ADMIN_PASSWORD=$(docker exec jenkins-lts cat /var/jenkins_home/secrets/initialAdminPassword)

# Install required plugins
echo "Installing required Jenkins plugins..."
plugins=(
    "git"
    "pipeline-stage-view"
    "blueocean"
    "docker-workflow"
    "credentials-binding"
    "ssh-agent"
)

for plugin in "${plugins[@]}"
do
    echo "Installing $plugin..."
    java -jar jenkins-cli.jar -s http://localhost:8080/ -auth admin:$JENKINS_ADMIN_PASSWORD install-plugin $plugin
done

echo "Restarting Jenkins to apply plugin changes..."
java -jar jenkins-cli.jar -s http://localhost:8080/ -auth admin:$JENKINS_ADMIN_PASSWORD safe-restart

echo "Waiting for Jenkins to restart..."
sleep 30

echo "Jenkins configuration completed!"
echo "Please manually set up the following credentials in Jenkins:"
echo "1. dockerhub-creds: Your DockerHub username and password"
echo "2. ec2-ssh-key: The SSH key to connect to your EC2 instance"
echo "Then create a new Pipeline job using your Jenkinsfile"
