#!/usr/bin/env bash
set -o errexit

python manage.py collectstatic --noinput
python manage.py migrate

# Start gunicorn
gunicorn Main_Project.wsgi:application 