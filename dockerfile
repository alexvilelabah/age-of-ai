FROM node:22-bookworm-slim

WORKDIR /app

COPY package.json package-lock.json ./
COPY client/package.json ./client/package.json
COPY server/package.json ./server/package.json
COPY shared/package.json ./shared/package.json

RUN npm ci --include=dev

COPY shared ./shared
COPY client ./client
COPY server ./server

# Make sure the workspace package is available
RUN npm install --include=dev

# Build client
RUN npm run build -w client

# Build server
RUN npm run build -w server

ENV NODE_ENV=production
ENV PORT=8080

EXPOSE 8080

CMD ["npm", "run", "start", "-w", "server"]
