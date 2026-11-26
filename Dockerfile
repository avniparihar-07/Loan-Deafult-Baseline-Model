FROM python:3.11-slim

WORKDIR /app

# Copy requirements
COPY ml-service/requirements.txt .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy application
COPY ml-service/ /app

# Expose port
EXPOSE 5000

# Run Flask app
# Render/Railway inject $PORT; 1 worker + threads fits the 512 MB free tier
# and keeps the in-memory OTP cooldown consistent.
CMD gunicorn api:app --bind 0.0.0.0:${PORT:-5000} --workers 1 --threads 4 --timeout 120
