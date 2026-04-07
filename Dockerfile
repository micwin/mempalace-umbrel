# syntax=docker/dockerfile:1.7

FROM python:3.12-slim AS base

ENV PYTHONUNBUFFERED=1 \
    MEMPALACE_HOME=/data/palace \
    MEMPALACE_PORT=5005

WORKDIR /app

RUN apt-get update && \
    apt-get install -y --no-install-recommends build-essential curl socat netcat-openbsd && \
    rm -rf /var/lib/apt/lists/*

RUN python -m venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"

COPY requirements.txt /tmp/requirements.txt
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r /tmp/requirements.txt && \
    rm /tmp/requirements.txt

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE ${MEMPALACE_PORT}
VOLUME ["/data"]

ENTRYPOINT ["/entrypoint.sh"]
