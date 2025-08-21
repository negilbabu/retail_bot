# syntax=docker/dockerfile:1.4
FROM python:3.10-slim-bullseye AS rasa_builder

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    curl \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN python -m venv /opt/venv && \
    /opt/venv/bin/pip install --upgrade pip && \
    /opt/venv/bin/pip install --no-cache-dir -r requirements.txt

# Copy all Rasa files needed for training
COPY data/ /app/data/
COPY domain.yml .
COPY config.yml .
COPY endpoints.yml .
COPY credentials.yml .
# COPY rules.yml . 
COPY actions/ /app/actions/

RUN /opt/venv/bin/rasa train

FROM python:3.10-slim-bullseye AS rasa_runtime

WORKDIR /app

COPY --from=rasa_builder /opt/venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"

COPY data/ /app/data/
COPY domain.yml .
COPY config.yml .
COPY endpoints.yml .
COPY credentials.yml .
# COPY rules.yml .
COPY actions/ /app/actions/
COPY --from=rasa_builder /app/models/ /app/models/

COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

EXPOSE 5005 5055

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]


