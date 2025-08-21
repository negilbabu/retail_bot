# syntax=docker/dockerfile:1.4

# Stage 1: Builder - Installs Streamlit and its dependencies
FROM python:3.10-slim-buster AS ui_builder

# Set the working directory
WORKDIR /app

# Copy only the requirements file
COPY requirements.txt .

# Optional: Install any system-level dependencies required by some Python packages.
# RUN apt-get update && apt-get install -y --no-install-recommends \
#     libsm6 libxext6 libxrender1 \ # Common for some image/GUI libraries
#     && rm -rf /var/lib/apt/lists/*

# Create a virtual environment and install dependencies
RUN python -m venv /opt/venv && \
    /opt/venv/bin/pip install --upgrade pip && \
    /opt/venv/bin/pip install --no-cache-dir -r requirements.txt

# Stage 2: Runtime - Copies only the necessary artifacts for running the UI
FROM python:3.10-slim-buster AS ui_runtime

# Set the working directory
WORKDIR /app

# Copy the virtual environment from the builder stage
COPY --from=ui_builder /opt/venv /opt/venv

# Add the virtual environment's bin directory to the PATH
ENV PATH="/opt/venv/bin:$PATH"

# Copy the Streamlit application file
COPY app.py .

# Expose the Streamlit default port
EXPOSE 8501

# Command to run the Streamlit application.
ENTRYPOINT ["streamlit"]
CMD ["run", "app.py", "--server.port=8501", "--server.address=0.0.0.0", "--server.enableCORS=true"]