# 1. Use lightweight Python
FROM python:3.11-slim

# 2. Prevent Python from creating junk files and force logs to show instantly
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# 3. Tell Flask where your app lives (matching your project structure)
ENV FLASK_APP=app/__init__.py

# 4. SECURITY: Create a non-root user (Enterprise standard)
RUN useradd -m appuser
WORKDIR /app
RUN chown appuser:appuser /app

# 5. Install dependencies (Cached layer for fast rebuilds)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 6. Physically copy and "bake" the code into the image (Immutability!)
COPY . .

# 7. Switch to the secure, non-root user. From here down, NO root commands can run.
USER appuser

# 8. Run using Gunicorn (The enterprise standard for Python web servers)
CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app:create_app()"]