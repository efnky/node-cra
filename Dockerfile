FROM node:20-alpine AS builder
WORKDIR /app
COPY package.json ./
RUN npm install
COPY public ./public
COPY src ./src
RUN npm run build

FROM node:20-alpine AS runner
ENV NODE_ENV=production
WORKDIR /app
RUN npm install -g serve@14
COPY --from=builder /app/build ./build
EXPOSE 3000
USER node
CMD ["serve", "-s", "build", "-l", "3000"]