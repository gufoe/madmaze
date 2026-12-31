# Build-only image: production has no container. /root/pro/bin/maze builds this stage,
# copies /app/build to /srv/maze and the host Caddy serves it.
FROM node:20-alpine AS builder
WORKDIR /app
COPY package.json yarn.lock ./
RUN yarn install --frozen-lockfile
COPY . .
RUN yarn build
