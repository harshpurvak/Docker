# stage 1

FROM node:22

WORKDIR /app

COPY . .

CMD ["npm","run","start"]