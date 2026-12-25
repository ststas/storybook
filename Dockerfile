# Stage 1: build the static Storybook (served under /storybook/, see .storybook/main.ts)
# The result is static files, the same for every CPU, so build once on the
# build machine's own platform
FROM --platform=$BUILDPLATFORM node:24-alpine AS build
WORKDIR /app

# Dependencies first: this layer is cached until package*.json changes
COPY package.json package-lock.json ./
# HUSKY=0: skip installing git hooks (no .git inside the image)
ENV HUSKY=0 STORYBOOK_DISABLE_TELEMETRY=1
RUN npm ci --no-audit --no-fund

COPY . .
RUN npm run build-storybook

# Stage 2: only the static files, served by nginx as a non-root user.
# The /storybook prefix is stripped by the ingress (Traefik StripPrefix),
# so nginx serves the build from its root
FROM nginxinc/nginx-unprivileged:1.30-alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/storybook-static /usr/share/nginx/html
EXPOSE 3000
