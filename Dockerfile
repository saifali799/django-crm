# 1. Use an official Python runtime as a parent image
FROM python:3.12-slim

# 2. Set environment variables to keep Python clean and responsive
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# 3. Set the working directory inside the container
WORKDIR /app

# 4. Install system dependencies required for compiling mysqlclient
RUN apt-get update && apt-get install -y \
    default-libmysqlclient-dev \
    build-essential \
    pkg-config \
    && rm -rf /var/lib/apt/lists/*

# 5. Copy requirements first to leverage Docker's caching mechanism
COPY requirements.txt /app/

# 6. Install Python dependencies
RUN pip install --no-cache-dir --upgrade pip \
    && pip install --no-cache-dir -r requirements.txt

# 7. Copy the rest of your application code into the container
COPY . /app/

# 8. Expose the port Django runs on
EXPOSE 8000

# 9. Run migrations, create an admin user if it doesn't exist, and start the server
CMD ["sh", "-c", "python manage.py migrate --noinput && DJANGO_SUPERUSER_PASSWORD=adminpassword123 python manage.py createsuperuser --noinput --username saif --email admin@example.com || true && python manage.py runserver 0.0.0.0:8000"]
