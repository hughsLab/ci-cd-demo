# Use official Python base image
FROM python:3.11-slim

# Set work directory
WORKDIR /app

# Copy dependency file and install
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy app code
COPY . .

# Default run command
CMD ["python", "hello.py"]
