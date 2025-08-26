#!/bin/bash
sudo dnf update -y
sudo dnf install -y httpd
sudo systemctl start httpd
sudo systemctl enable httpd
# Create a simple webpage
echo "<h1>Hello from Terraform EC2 Web Server!</h1>" | sudo tee /var/www/html/index.html
