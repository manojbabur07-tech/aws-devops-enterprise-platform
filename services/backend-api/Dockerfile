FROM node:20-alpine AS builder
WORKDIR /app
COPY package.json ./
RUN npm install --omit=dev

FROM node:20-alpine
WORKDIR /app
COPY --from=builder /app/node_modules ./node_modules
COPY server.js package.json ./
RUN chown -R node:node /app
USER node
EXPOSE 8080
CMD ["node", "server.js"]
