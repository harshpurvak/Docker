# stage 1

FROM node:24-slim AS build

WORKDIR /app

COPY ./package-lock.json .
COPY ./package.json .

RUN npm install

COPY . .

RUN npm run build


#stage 2

FROM gcr.io/distroless/nodejs22-debian13:nonroot

WORKDIR /app

COPY --from=build /app .

CMD ["/app/src/server.js"] 

