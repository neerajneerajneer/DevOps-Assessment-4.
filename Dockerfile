
# Stage 1: Build dependencies
FROM python:3.14-slim AS builder

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir --prefix=/install -r requirements.txt


# Stage 2: Secure runtime
FROM python:3.14-slim

WORKDIR /app

COPY --from=builder /install /usr/local
COPY app.py .

# Create and use a non-root user
RUN useradd --create-home appuser

USER appuser

EXPOSE 5000

# Check application health
HEALTHCHECK --interval=30s --timeout=5s \
    CMD python -c "import urllib.request; urllib.request.urlopen('http://127.0.0.1:5000/health')" || exit 1

# Start the Flask application
CMD ["python", "app.py"]
