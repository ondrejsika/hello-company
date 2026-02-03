FROM golang:1.25 AS build
WORKDIR /build
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 go build .

FROM debian:13-slim
COPY --from=build /build/hello-company /usr/local/bin/hello-company
CMD ["/usr/local/bin/hello-company"]
EXPOSE 8000
