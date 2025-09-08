#!/bin/bash

# Simple monitoring script for the Todo application

APP_URL="http://localhost:5000"  # Change this to your EC2 IP when deployed
CHECK_INTERVAL=60  # Check every 60 seconds

echo "Starting Todo App monitoring..."
echo "Press Ctrl+C to stop monitoring"

while true; do
  timestamp=$(date +"%Y-%m-%d %H:%M:%S")
  
  # Check if the application is responding
  status_code=$(curl -s -o /dev/null -w "%{http_code}" $APP_URL)
  
  if [ $status_code -eq 200 ]; then
    echo "[$timestamp] App is UP (Status: $status_code)"
  else
    echo "[$timestamp] App is DOWN (Status: $status_code)"
    # Here you could add notification code (email, SMS, etc.)
  fi
  
  sleep $CHECK_INTERVAL
done
