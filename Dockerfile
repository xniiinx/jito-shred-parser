FROM rust:1.83.0-alpine as builder

RUN apk add --no-cache musl-dev gcc bash

WORKDIR /app

COPY . .

EXPOSE 8080

CMD ["cargo", "run"]
