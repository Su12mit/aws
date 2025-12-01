#!/bin/bash
set -e

echo "===== Updating Ubuntu ====="
sudo apt-get update -y

echo "===== Installing Apache on Ubuntu ====="
sudo apt-get install -y apache2
sudo systemctl enable apache2
sudo systemctl start apache2

echo "===== Cleaning old website files ====="
sudo rm -rf /var/www/html/*

echo "===== Deployment Script Completed Successfully (Ubuntu) ====="
