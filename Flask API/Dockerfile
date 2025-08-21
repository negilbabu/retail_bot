# Use Python 3.10 slim image
FROM python:3.10-slim

# Set working directory
WORKDIR /app

# Install OS-level dependencies (build tools)
RUN apt-get update && apt-get install -y curl\
    build-essential \
    libsqlite3-dev \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements first (to leverage Docker caching)
COPY requirements.txt .

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy application code
COPY . .

# Copy the entrypoint script into the container
COPY entrypoint.sh .

# Make the script executable
RUN chmod +x entrypoint.sh

# Environment variables
ENV PYTHONUNBUFFERED=1 \
    FLASK_APP=app.py \
    FLASK_ENV=production

# Expose Flask API port
EXPOSE 5000

# Use gunicorn for production
# CMD ["gunicorn", "--bind", "0.0.0.0:5000", "wsgi:app"]
ENTRYPOINT ["./entrypoint.sh"]