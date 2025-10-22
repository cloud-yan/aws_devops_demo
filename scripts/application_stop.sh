#!/bin/bash
# Stop the application
echo "Stopping Node.js application..."
cd /home/ec2-user/nodejs-app
pm2 stop nodejs-app || true
pkill -f "node app.js" || true
echo "Application stopped successfully at $(date)" >> /var/log/codedeploy.log