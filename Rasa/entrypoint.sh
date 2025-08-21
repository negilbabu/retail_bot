#!/bin/bash
set -e

echo "Starting Rasa Action Server..."
rasa run actions --port 5055 &

sleep 5

echo "Starting Rasa Core..."
exec rasa run --enable-api --cors "*" --port 5005
