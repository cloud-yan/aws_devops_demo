# #!/bin/bash
# # Update system
# yum update -y

# # Install Node.js
# curl -sL https://rpm.nodesource.com/setup_18.x | bash -
# yum install -y nodejs

# # Install CodeDeploy Agent
# yum install -y ruby
# wget https://aws-codedeploy-${AWS_REGION}.s3.${AWS_REGION}.amazonaws.com/latest/install
# chmod +x ./install
# ./install auto
# service codedeploy-agent start

# # Install PM2
# npm install -g pm2

# # Create application directory
# mkdir -p /home/ec2-user/nodejs-app

# # Configure CloudWatch Agent if needed
# yum install -y amazon-cloudwatch-agent

# echo "EC2 instance setup completed at $(date)" >> /var/log/user-data.log



#!/bin/bash
# Update system
yum update -y

# Get AWS Region
AWS_REGION=$(curl -s http://169.254.169.254/latest/meta-data/placement/region)

# Install Node.js
curl -sL https://rpm.nodesource.com/setup_18.x | bash -
yum install -y nodejs

# Install CodeDeploy Agent
yum install -y ruby
wget https://aws-codedeploy-${AWS_REGION}.s3.${AWS_REGION}.amazonaws.com/latest/install
chmod +x ./install
./install auto
systemctl enable codedeploy-agent
systemctl start codedeploy-agent

# Install PM2
npm install -g pm2

# Create application directory
mkdir -p /home/ec2-user/nodejs-app
chown ec2-user:ec2-user /home/ec2-user/nodejs-app

echo "EC2 instance setup completed at $(date)" >> /var/log/user-data.log