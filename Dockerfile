FROM node:26-trixie-slim

WORKDIR /guessit

COPY package.json package-lock.json ./

RUN npm ci

COPY ./ ./

USER node

CMD ["node", "server.js"]