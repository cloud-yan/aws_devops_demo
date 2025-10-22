#!/bin/bash
cd /home/ec2-user/nodejs-app
echo "Installing dependencies..."
npm install --production
chown -R ec2-user:ec2-user /home/ec2-user/nodejs-app
echo "Dependencies installed at $(date)" >> /var/log/codedeploy.log