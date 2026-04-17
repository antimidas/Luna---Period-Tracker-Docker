FROM node:20-alpine

WORKDIR /app

# Install dependencies
COPY backend/package.json backend/package-lock.json* ./
RUN npm install --omit=dev

# Copy backend source
COPY backend/server.js ./

# Copy frontend (served by Express as static files)
COPY frontend/ ./frontend/

EXPOSE 3001

CMD ["node", "server.js"]
