#!/bin/bash
echo "Installing Process Monitoring..."

# Create log file
sudo touch /var/log/monitoring.log
sudo chmod 644 /var/log/monitoring.log

# Script is already in /usr/local/bin/process-monitoring/
# Just ensure it's executable
sudo chmod +x /usr/local/bin/process-monitoring/monitoring.sh

# Copy systemd files
sudo cp monitoring.service /etc/systemd/system/
sudo cp monitoring.timer /etc/systemd/system/

# Reload systemd and enable timer
sudo systemctl daemon-reload
sudo systemctl enable monitoring.timer
sudo systemctl start monitoring.timer

echo "Installation complete!"
echo "Check status: sudo systemctl status monitoring.timer"
echo "View logs: sudo cat /var/log/monitoring.log"
