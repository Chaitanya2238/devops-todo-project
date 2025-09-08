# Step 1: Specify the base image to build from. We'll use a lightweight version of Python 3.9.
FROM python:3.9-slim

# Step 2: Set the working directory inside the container. All subsequent commands will run from here.
WORKDIR /app

# Step 3: Copy the dependencies file into the container.
COPY requirements.txt .

# Step 4: Install the Python dependencies specified in requirements.txt.
RUN pip install --no-cache-dir -r requirements.txt && \
    apt-get update && \
    apt-get install -y curl && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Step 5: Copy the rest of the application code (app.py, templates folder, etc.) into the container.
COPY . .

# Step 6: Inform Docker that the container listens on port 5000 at runtime.
EXPOSE 5000

# Add a health check to monitor application status
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD curl -f http://localhost:5000/ || exit 1

# Step 7: Define the command that runs when the container starts. This executes our Flask app.
CMD ["python", "app.py"]