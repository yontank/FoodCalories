# ---- Stage 1: install dependencies (shared base) ----
FROM public.ecr.aws/docker/library/node:20-alpine AS deps

WORKDIR /app

COPY package*.json ./
RUN npm ci

# ---- Stage 2: development (vite dev server) ----
FROM deps AS dev

COPY . .

EXPOSE 5173

CMD ["npm", "run", "dev", "--", "--host"]

# ---- Stage 3: build (produces /app/dist) ----
FROM deps AS build

COPY . .
RUN npm run build

# ---- Stage 4: production (Caddy serving static files, automatic HTTPS) ----
FROM public.ecr.aws/docker/library/caddy:2-alpine AS prod

COPY --from=build /app/dist /usr/share/caddy
COPY Caddyfile /etc/caddy/Caddyfile

EXPOSE 80 443
