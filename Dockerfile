FROM node:24-alpine

WORKDIR /usr/app

COPY app/ /usr/app

RUN npm install

EXPOSE 3000

CMD ["node","server.js"]