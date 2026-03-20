FROM node:22-slim

# Install build tools for native modules (better-sqlite3)
RUN apt-get update && apt-get install -y \
    python3 \
    make \
    g++ \
    p7zip-full \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copy package files first for better caching
COPY package.json ./

# Install dependencies
RUN npm install --omit=optional

# Copy the rest of the application
COPY . .

# Create necessary directories
RUN mkdir -p src/database

# The bot reads TOKEN from src/.env - we create it from env var at runtime
CMD sh -c 'echo "TOKEN=$TOKEN" > src/.env && node --expose-gc --max-old-space-size=256 starter.js'
