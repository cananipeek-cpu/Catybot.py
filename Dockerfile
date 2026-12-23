FROM python:3.11-slim

WORKDIR /app

# Install system dependencies for Playwright & Greenlet
RUN apt-get update && apt-get install -y \
    gcc g++ libffi-dev python3-dev \
    libnss3 libatk-bridge2.0-0 libgtk-3-0 libgbm-dev \
    && rm -rf /var/lib/apt/lists/*

# Install Python dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Install Playwright Browsers
RUN playwright install chromium

# Copy code
COPY . .

# Run the bot
CMD ["python3", "catybot.py"]
