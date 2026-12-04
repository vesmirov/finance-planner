VERSION ?= $(shell git describe --tags --always --dirty 2>/dev/null || echo dev)
LDFLAGS  = -ldflags "-s -w -X main.version=$(VERSION)"

.PHONY: up down dev web test lint build clean

up:            ## the whole stack in containers: web + api
	docker compose up -d --build --wait

down:
	docker compose down

dev:           ## fast iteration: API via go run, database in api/finance.db
	cd api && go run ./cmd/finance

web:           ## Vite dev server
	cd web && npm run dev

test:
	cd api && go test ./...

lint:
	cd api && golangci-lint run
	cd web && npm run lint

build:
	cd api && go build $(LDFLAGS) -o dist/finance ./cmd/finance
	cd web && npm run build

clean:
	rm -rf api/dist web/dist
