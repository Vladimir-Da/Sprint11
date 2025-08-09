
FROM golang:1.24.4-alpine AS builder
WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN  go build -o parcel .

FROM golang:1.24.4-alpine
WORKDIR /app
COPY --from=builder /app/parcel .
COPY --from=builder /app/tracker.db .
ENTRYPOINT ["/app/parcel"]
