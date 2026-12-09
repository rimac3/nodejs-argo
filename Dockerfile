FROM node:24-alpine

WORKDIR /app
COPY . .

RUN apk add --no-cache openssl curl gcompat iproute2 coreutils bash \
    && npm install --omit=dev

EXPOSE 3000
CMD ["node", "index.js"]
