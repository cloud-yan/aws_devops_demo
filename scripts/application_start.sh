#!/bin/bash
cd /home/ec2-user/nodejs-app
echo "Starting application..."
export NODE_ENV=production
export APP_VERSION=1.0.0
export AWS_REGION=$(curl -s http://169.254.169.254/latest/meta-data/placement/region)

# Start application with PM2
pm2 start app.js --name "nodejs-app" -i max
pm2 save
pm2 startup

echo "Application started successfully at $(date)" >> /var/log/codedeploy.log