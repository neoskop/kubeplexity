FROM node:26.14.0-bookworm@sha256:a267362a914c45558402f13d3060af8fabefaee587799f2bb03f688108779f4d AS base
USER node
WORKDIR /home/node/app
COPY package*.json ./
EXPOSE 8080

FROM base AS development
ENV DEBUG=true
RUN npm ci
COPY . .
CMD [ "npm", "start" ]