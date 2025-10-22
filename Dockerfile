# Use an official lightweight Python image
FROM python:3.13-slim

# Set environment variables
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Set work directory
WORKDIR /code

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements and install
COPY requirements.txt ./
RUN pip install --upgrade pip && pip install -r requirements.txt

# Copy the rest of the code
COPY . .

# Expose the port (Spaces expects 7860 or 5000 for Flask)
EXPOSE 7860

# Hugging Face Spaces expects the app to run on 0.0.0.0:7860
ENV PORT=7860

# Run the app
CMD ["python", "webapp.py"]
