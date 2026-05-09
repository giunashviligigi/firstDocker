FROM node:22-alpine

RUN addgroup -S app && adduser -S app -G app

WORKDIR /app

# Copy dependency manifests first to maximize build cache reuse.
COPY package*.json ./
RUN npm ci

# Copy source files after dependencies are installed.
COPY . .

# Run as non-root user.
RUN chown -R app:app /app
USER app

EXPOSE 5173

# Vite must listen on all interfaces inside containers.
CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0"]