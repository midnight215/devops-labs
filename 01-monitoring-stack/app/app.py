from flask import Flask, request, Response
from prometheus_client import Counter, Histogram, generate_latest, CONTENT_TYPE_LATEST
import random
import time

app = Flask(__name__)

REQUESTS = Counter('demo_app_requests_total', 'Total HTTP requests')
REQUEST_LATENCY = Histogram('demo_app_request_duration_seconds', 'Request latency seconds')

@app.route('/')
def index():
    REQUESTS.inc()
    # simulate some processing
    with REQUEST_LATENCY.time():
        t = random.random() * 0.3
        time.sleep(t)
    return 'OK\n'

@app.route('/metrics')
def metrics():
    return Response(generate_latest(), mimetype=CONTENT_TYPE_LATEST)

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=8000)

