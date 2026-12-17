FROM node:26.15.1-bookworm@sha256:8bca02af86d9d9204c2e7c0fcb8da0a862a7f78bd3c7a2523d42d6c4c956ac85 AS base
USER node
WORKDIR /home/node/app
COPY package*.json ./
EXPOSE 8080

FROM base AS development
ENV DEBUG=true
RUN npm ci
COPY . .
CMD [ "npm", "start" ]