# Use the official Node.js image
FROM node:20-alpine

# Set the working directory
WORKDIR /app

# Copy package files first (better layer caching)
COPY package*.json ./

# Install production dependencies only
RUN npm ci --omit=dev

# Copy the rest of the project (backend + frontend static files)
COPY . .

# Expose the application port
EXPOSE 3000

# Start the application
CMD ["npm", "start"]