FROM golang:1.25 AS build
WORKDIR /app
COPY . . 
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o docker-server .


FROM debian:stable-slim
# COPY source destination
WORKDIR /bin
COPY --from=build /app/docker-server /bin/docker-server
ENV PORT=8991
CMD ["/bin/docker-server"]
