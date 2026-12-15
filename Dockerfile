FROM public.ecr.aws/docker/library/node:26.3.1-bookworm AS builder
WORKDIR /app
# Install pnpm (keep in sync with "packageManager" in package.json)
RUN npm install -g pnpm@12.9.1
# Copy dependency files first for better layer caching.
# pnpm-workspace.yaml holds the overrides and allowed build scripts.
COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./
# Install dependencies
RUN pnpm install --frozen-lockfile
# Copy project files
COPY tsconfig.json ./
COPY src ./src
# Build
RUN pnpm run build


FROM public.ecr.aws/docker/library/node:26.3.1-bookworm
WORKDIR /app
RUN npm install -g pnpm@12.9.1
COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./
# Install production dependencies only
RUN pnpm install --prod --frozen-lockfile
COPY --from=builder /app/dist ./dist
# COPY Templates ./Templates
ENV NODE_ENV=production
ENV NODE_OPTIONS="--max-old-space-size=6144"
ENV NODE_COMPILE_CACHE="/app/.cache/node-compile-cache"
# Run node directly so it receives SIGTERM from the container runtime
CMD ["node", "dist/index.js"]
