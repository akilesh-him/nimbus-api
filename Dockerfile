# Nimbus API: Fastify server with WebSocket routes and the static embed page.
FROM oven/bun:latest
WORKDIR /app
ENV NODE_ENV=production

COPY package.json bun.lock* ./
RUN bun install --frozen-lockfile || bun install

COPY . .

EXPOSE 3000
CMD ["bun", "api/index.ts"]
