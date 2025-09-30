# Multi-stage Docker build with preloaded card database
FROM node:18-alpine AS frontend-build

WORKDIR /app/frontend
COPY frontend/package*.json ./
RUN npm install

COPY frontend/ ./
RUN npm run build

# Final production image
FROM python:3.10-slim

WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Install Python dependencies
COPY backend/requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

# Copy backend application (excluding images to avoid duplication)
COPY backend/ ./

# Copy banlist file 
COPY 2003.lflist.conf ./

# Copy built frontend
COPY --from=frontend-build /app/frontend/dist ./static

# Create docker-data directories and data directory
RUN mkdir -p /app/docker-data/binders \
    && mkdir -p /app/docker-data/decklists \
    && mkdir -p /app/data

# Note: Images are already copied with the backend/ folder above
# Note: preloaded.db is copied with the backend/ folder above

# Note: preloaded.db is copied with the backend/ folder above

EXPOSE 8000

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
    CMD curl -f http://localhost:8000/health || exit 1

CMD ["python", "main.py"]