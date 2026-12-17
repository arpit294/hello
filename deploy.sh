#!/bin/bash

# Exit immediately if any command fails
set -e

echo "Updating system packages..."
sudo apt-get update -y

echo "Installing Apache2 web server..."
sudo apt-get install -y apache2

echo "Starting and enabling Apache2..."
sudo systemctl start apache2
sudo systemctl enable apache2

echo "Allowing HTTP traffic through UFW firewall..."
sudo ufw allow 'Apache' || true

echo "Deploying static website files..."
# Clear existing default files
sudo rm -rf /var/www/html/*

# Create a sample index.html (Replace this block with git clone or cp commands for your actual files)
sudo tee /var/www/html/index.html > /dev/null << 'EOF'
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Static Site Deployed</title>
    <style>
        body { font-family: Arial, sans-serif; text-align: center; padding-top: 50px; background-color: #f4f4f9; }
        h1 { color: #333; }
    </style>
</head>
<body>
    <h1>Deployment Successful!</h1>
    <p>Your static website is live on Ubuntu.</p>
</body>
</html>
EOF

echo "Setting proper file permissions..."
sudo chown -R www-data:www-data /var/www/html
sudo chmod -R 755 /var/www/html

echo "Restarting Apache2..."
sudo systemctl restart apache2
