# ---------- Build stage ----------
FROM node:20-alpine AS build
WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .
RUN npm run build -- --configuration production

# ---------- Runtime stage ----------
FROM node:20-alpine
WORKDIR /app

COPY --from=build /app/dist/DeveloperPortal-UI ./dist
COPY package*.json ./
RUN npm install --omit=dev

EXPOSE 4000
CMD ["node", "dist/server/main.js"]
