# Use an official lightweight Python image
FROM python:3.11-slim

# Setting the working directory inside the container
WORKDIR /app

# Copies Python script into the container
COPY app.py .

# Runs the Python script when the container starts
CMD ["python", "app.py"]