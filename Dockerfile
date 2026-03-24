# Stage 1: Build
FROM node:20-alpine AS build

RUN apk add --no-cache build-base gcc autoconf automake zlib-dev libpng-dev vips-dev

WORKDIR /opt/app

COPY package.json package-lock.json* ./
RUN npm ci

COPY . .

ENV NODE_ENV=production
RUN npm run build

# Stage 2: Production
FROM node:20-alpine AS production

RUN apk add --no-cache vips-dev

WORKDIR /opt/app

ENV NODE_ENV=production

COPY --from=build /opt/app/package.json /opt/app/package-lock.json* ./
RUN npm ci --omit=dev

COPY --from=build /opt/app/dist ./dist
COPY --from=build /opt/app/favicon.png ./favicon.png
COPY --from=build /opt/app/public ./public

RUN chown -R node:node /opt/app
USER node

EXPOSE 1337

CMD ["npm", "run", "start"]
