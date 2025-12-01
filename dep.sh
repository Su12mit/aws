#!/bin/bash

sudo apt update -y
sudo apt install apache2 -y

# Remove default web page
sudo rm -f /var/www/html/index.html

# Restart Apache
sudo systemctl restart apache2
