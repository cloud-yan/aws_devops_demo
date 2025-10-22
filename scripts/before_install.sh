#!/bin/bash
# Cleanup previous deployment
echo "Cleaning up previous deployment..."
rm -rf /home/ec2-user/nodejs-app-backup
mkdir -p /home/ec2-user/nodejs-app-backup
cp -r /home/ec2-user/nodejs-app/* /home/ec2-user/nodejs-app-backup/ || true
rm -rf /home/ec2-user/nodejs-app
mkdir -p /home/ec2-user/nodejs-app
echo "Cleanup completed at $(date)" >> /var/log/codedeploy.log