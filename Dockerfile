# --- Stage 1: Build ---
FROM node:18-alpine AS builder

# Create app directory
WORKDIR /app

# Install dependencies first (better for Docker caching)
COPY package*.json ./
RUN npm install

# Copy source code and build
COPY . .
RUN npm run build

# --- Stage 2: Production ---
FROM node:18-alpine AS production

WORKDIR /app

# Only copy production dependencies
COPY package*.json ./
RUN npm ci --only=production

# Copy compiled code from the builder stage
COPY --from=builder /app/dist ./dist

# Run the app
EXPOSE 3000
CMD ["node", "dist/app.js"]
