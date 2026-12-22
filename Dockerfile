
# Stage 1: Build Go application
FROM golang:1.22.5 AS builder

WORKDIR /app

COPY go.mod ./

RUN go mod download

COPY . .

# Build a statically linked Linux executable
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o main .

# Stage 2: Distroless production image
FROM gcr.io/distroless/static-debian12:nonroot

WORKDIR /app

COPY --from=builder /app/main ./main
COPY --from=builder /app/static ./static

EXPOSE 8080

CMD ["./main"]
