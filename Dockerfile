FROM node:20-alpine AS base
WORKDIR /app
COPY package*.json .
RUN npm ci

FROM base AS test
COPY . .
CMD ["npm", "test"]

FROM base AS production
ENV NODE_ENV=production
RUN npm ci --only=production
COPY app/ ./app/
EXPOSE 3000
CMD ["node", "app/index.js"]
