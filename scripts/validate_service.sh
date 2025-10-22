#!/bin/bash
echo "Validating service..."
sleep 30  # Wait for application to start

# Check if application is responding
max_retries=10
retry_count=0

while [ $retry_count -lt $max_retries ]; do
    response=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:3000/health || true)
    
    if [ "$response" = "200" ]; then
        echo "Service validation successful"
        echo "Service validation successful at $(date)" >> /var/log/codedeploy.log
        exit 0
    fi
    
    echo "Validation attempt $((retry_count + 1)) failed. HTTP Status: $response"
    sleep 10
    retry_count=$((retry_count + 1))
done

echo "Service validation failed after $max_retries attempts"
echo "Service validation failed at $(date)" >> /var/log/codedeploy.log
exit 1