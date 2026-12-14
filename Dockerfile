FROM python:3.12-slim

ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    DETECT_DATA_DIR=/tmp/detect \
    DETECT_REMOTE_ONLY=1

WORKDIR /app

COPY deploy.zip /tmp/deploy.zip
RUN python -c "import zipfile,os; zipfile.ZipFile('/tmp/deploy.zip').extractall('/app'); print('APP:', os.listdir('/app')); print('DASH:', os.listdir('/app/dashboard') if os.path.isdir('/app/dashboard') else 'MISSING')"
RUN test -f /app/dashboard/server.py
RUN mkdir -p /tmp/detect

EXPOSE 8787

CMD ["sh", "-c", "python dashboard/server.py --host 0.0.0.0 --port ${PORT:-8787}"]
