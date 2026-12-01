#!/bin/sh
set -e

echo "Running database migrations..."
python manage.py migrate --noinput

echo "Loading demo data..."
python manage.py seed_data

echo "Collecting static files..."
python manage.py collectstatic --noinput

echo "Starting Gunicorn..."
exec gunicorn cyberhouse.wsgi:application \
    --bind 0.0.0.0:8000 \
    --workers 3 \
    --timeout 120
