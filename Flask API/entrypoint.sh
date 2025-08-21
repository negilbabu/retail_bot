#!/bin/sh

# This script ensures the database is ready before starting the app.

# Exit immediately if a command exits with a non-zero status.
set -e

# Apply database migrations
echo "Applying database migrations... 🚀"
flask db upgrade

# Start the Gunicorn server
# The "exec" command replaces the shell process with the Gunicorn process.
echo "Starting Gunicorn... 🦄"
exec gunicorn --bind 0.0.0.0:5000 --timeout 120 wsgi:app