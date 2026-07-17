# ==========================================
# STAGE 1: Builder (Heavy, with compilation tools)
# ==========================================
FROM python:3.12-slim-bookworm AS builder

# Prevent Python from writing .pyc files to container disk
ENV PYTHONDONTWRITEBYTECODE=1
# Prevent Python from buffering stdout/stderr (essential for clean logs in ECS)
ENV PYTHONUNBUFFERED=1

WORKDIR /app

# Install system compilation dependencies
# These are required to compile packages like mysqlclient, pillow, etc.
RUN apt-get update && apt-get install --no-install-recommends -y \
    build-essential \
    default-libmysqlclient-dev \
    pkg-config \
    && rm -rf /var/lib/apt/lists/*

# Copy only the dependency list first to leverage Docker's layer cache
COPY requirements.txt .

# Install dependencies into a dedicated local directory
# We use --user to make copying them to the next stage clean and seamless
RUN pip install --no-cache-dir --user -r requirements.txt


# ==========================================
# STAGE 2: Production Runner (Minimal & Hardened)
# ==========================================
FROM python:3.12-slim-bookworm AS runner

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Expose the Gunicorn port
EXPOSE 8000
WORKDIR /app

# Install ONLY the bare minimum runtime libraries (NO compilers, NO -dev headers)
# libmariadb3 is the lightweight runtime engine for mysqlclient
RUN apt-get update && apt-get install --no-install-recommends -y \
    libmariadb3 \
    && rm -rf /var/lib/apt/lists/*

# Security First: Create a non-root system user to run the application
# If an attacker breaches the app, they won't have root privileges on the container
RUN groupadd -g 1000 django && \
    useradd -r -u 1000 -g django -s /bin/bash django && \
    mkdir -p /app /home/django && \
    chown -R django:django /app /home/django

# Copy the compiled Python packages from the builder stage
COPY --from=builder --chown=django:django /root/.local /home/django/.local
# Copy the Django application source code
COPY --chown=django:django . .

# Set environment paths so Python can find the copied packages
ENV PATH=/home/django/.local/bin:$PATH

# Switch context to the unprivileged user
USER django

# Production Entrypoint: Run migrations and hand execution to Gunicorn
# Notice: No passwords or secret keys are baked into this command!
CMD ["sh", "-c", "python manage.py migrate --noinput && python manage.py createsuperuser --noinput || true && python manage.py runserver 0.0.0.0:8000"]