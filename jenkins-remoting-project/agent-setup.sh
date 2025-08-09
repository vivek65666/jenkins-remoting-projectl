#!/bin/bash

# Agent Setup Script
# Run this on the Jenkins Agent machine

echo "Updating system..."
sudo apt update -y

echo "Installing Java (OpenJDK 11)..."
sudo apt install openjdk-11-jdk -y

echo "Verifying Java installation..."
java -version

echo "Creating Jenkins Agent directory..."
mkdir -p ~/jenkins-agent
cd ~/jenkins-agent

echo "Downloading Jenkins agent.jar..."
wget http://<JENKINS_MASTER_IP>:8080/jnlpJars/agent.jar

echo "Starting Jenkins Agent..."
# Replace <jnlpUrl> and <secret> with values from your Jenkins node configuration
java -jar agent.jar -jnlpUrl http://<JENKINS_MASTER_IP>:8080/computer/<NODE_NAME>/slave-agent.jnlp -secret <SECRET_KEY> -workDir "/home/jenkins-agent"
