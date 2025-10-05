# syntax=docker/dockerfile:1

FROM node:18-alpine

# LABEL maintainer="Your Name <you@example.com>"
LABEL org.opencontainers.image.source="https://github.com/Niloy-Sarker/dhakaflix-stremio-addon"

# Create and set working directory
WORKDIR /app

# Copy package files and install dependencies first
COPY package*.json ./
RUN npm ci --only=production

# Copy the rest of the app
COPY . .

# Expose port (optional if your app listens on 3000)
EXPOSE 7001

# Start the app
CMD ["npm", "start"]
