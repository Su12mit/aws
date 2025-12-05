#!/usr/bin/env bash

# kill any servers that may be running in the background 
sudo pkill -f runserver

# kill frontend servers if you are deploying any frontend
# sudo pkill -f tailwind
# sudo pkill -f node

cd /home/ubuntu/django-aws_cicd/

# activate virtual environment
python3 -m venv venv
source venv/bin/activate

install requirements.txt
pip install -r /home/ubuntu/django-aws_cicd/requirements.txt

echo "➡️ Running migrations to initialize SQLite DB..."
python3 manage.py makemigrations --noinput || true
python3 manage.py migrate --noinput


# run server
screen -d -m python3 manage.py runserver 0:8000
