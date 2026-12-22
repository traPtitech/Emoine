FROM node:24.24.0-alpine3.25 AS client-build
RUN apk add --update --no-cache openjdk17-jre-headless
WORKDIR /github.com/traPtitech/Emoine/client
COPY ./client/package*.json ./
COPY ./client/openapitools.json ./
COPY ./client/scripts ./scripts
COPY ./docs ../docs
RUN npm ci
COPY ./client .
ARG HOST
RUN HOST=$HOST npm run build

FROM golang:1.27.5-alpine3.25 AS server-build
RUN apk add --update --no-cache git curl make protoc
WORKDIR /go/src/github.com/traPtitech/Emoine
COPY ./go.* ./
RUN go mod download
RUN go install google.golang.org/protobuf/cmd/protoc-gen-go@v1.36.12
RUN mkdir -p ./router/handler
COPY . .
RUN make proto
RUN go build

FROM alpine:3.25.0
WORKDIR /app
RUN apk --update --no-cache add tzdata ca-certificates openssl && \
  cp /usr/share/zoneinfo/Asia/Tokyo /etc/localtime && \
  rm -rf /var/cache/apk/*
ENV DOCKERIZE_VERSION v0.6.1
RUN wget https://github.com/jwilder/dockerize/releases/download/$DOCKERIZE_VERSION/dockerize-alpine-linux-amd64-$DOCKERIZE_VERSION.tar.gz \
 && tar -C /usr/local/bin -xzvf dockerize-alpine-linux-amd64-$DOCKERIZE_VERSION.tar.gz \
 && rm dockerize-alpine-linux-amd64-$DOCKERIZE_VERSION.tar.gz
COPY --from=client-build /github.com/traPtitech/Emoine/client/dist ./web/dist
COPY --from=server-build /go/src/github.com/traPtitech/Emoine ./
ENTRYPOINT ./Emoine
