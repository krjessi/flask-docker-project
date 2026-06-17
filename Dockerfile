# Base image (OS)
FROM python:3.12-slim

# Working Directory
WORKDIR /app

# Copy src code to container
COPY . .

# Run the build commands
RUN pip install --no-cache-dir -r requirements.txt

# Expose port 80
EXPOSE 80

# serve the app / run the app (keep it running)
CMD ["python","run.py"]
