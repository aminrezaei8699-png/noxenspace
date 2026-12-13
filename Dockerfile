FROM node:22-slim

# CA certificates are needed for the engine downloads and for TLS
RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates curl \
 && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY package.json ./
RUN npm install --omit=dev --no-audit --no-fund && npm cache clean --force

COPY ion.js ./

# writable folder for panel data (configs, plans, password)
RUN mkdir -p /data /app/bk-data && chown -R node:node /data /app
USER node

ENV NODE_ENV=production
EXPOSE 80 8080 3000
CMD ["node", "ion.js"]
