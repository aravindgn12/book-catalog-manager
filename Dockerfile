FROM node:18.20-bookworm-slim AS ui
WORKDIR /ui
COPY frontend/package*.json ./
RUN npm ci
COPY frontend/ ./
RUN npm run build

FROM node:22-bookworm-slim
WORKDIR /app
ENV NODE_ENV=production SERVE_UI=true BIND_HOST=0.0.0.0
COPY backend/package*.json ./
RUN npm ci --omit=dev
COPY backend/server.js ./
COPY --from=ui /ui/dist/book-management-system ./public
USER node
EXPOSE 3100
CMD ["node", "server.js"]
