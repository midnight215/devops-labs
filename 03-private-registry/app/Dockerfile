FROM python:3.11-slim

WORKDIR /app
RUN pip install --no-cache-dir tornado==6.4.1 \
 && useradd -r -u 10001 app
COPY server.py .

USER app
EXPOSE 8888
CMD ["python", "server.py"]
