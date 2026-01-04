from golang:1.25 as builder

workdir /usr/src/app

copy . .
run go build -ldflags="-s -w" -v -o /usr/local/bin/app ./...

from scratch

copy --from=builder /usr/local/bin .

entrypoint ["/app"]

