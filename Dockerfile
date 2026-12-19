FROM node:26.15.1-bookworm@sha256:7c3962174e5880a36b74e44dccae51732f84818f4223577994084ffbcb2dc9da AS base
USER node
WORKDIR /home/node/app
COPY package*.json ./
EXPOSE 8080

FROM base AS development
ENV DEBUG=true
RUN npm ci
COPY . .
CMD [ "npm", "start" ]