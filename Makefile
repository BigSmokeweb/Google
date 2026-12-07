APP_NAME := google_maps_scraper
VERSION := 1.30.1
VERSION_LDFLAGS := -X github.com/gosom/google-maps-scraper/runner.releaseVersion=v$(VERSION)

default: help

# generate help info from comments: thanks to https://marmelab.com/blog/2016/02/29/auto-documented-makefile.html
help: ## help information about make commands
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-30s\033[0m %s\n", $$1, $$2}'

vet: ## runs go vet
	go vet ./...

format: ## runs go fmt
	gofmt -s -w .

test: ## runs the unit tests
	go test -v -race -timeout 5m ./...

test-cover: ## outputs the coverage statistics
	go test -v -race -timeout 5m ./... -coverprofile coverage.out
	go tool cover -func coverage.out
	rm coverage.out

test-cover-report: ## an html report of the coverage statistics
	go test -v ./... -covermode=count -coverpkg=./... -coverprofile coverage.out
	go tool cover -html coverage.out -o coverage.html
	open coverage.html

vuln: ## runs vulnerability checks
	go tool govulncheck -C . -show verbose -format text -scan symbol ./...

lint: ## runs the linter
	go tool golangci-lint -v run ./...

cross-compile: ## cross compiles the application
	CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -ldflags="$(VERSION_LDFLAGS)" -o bin/$(APP_NAME)-${VERSION}-linux-amd64
	CGO_ENABLED=0 GOOS=linux GOARCH=arm64 go build -ldflags="$(VERSION_LDFLAGS)" -o bin/$(APP_NAME)-${VERSION}-linux-arm64
	CGO_ENABLED=0 GOOS=darwin GOARCH=amd64 go build -ldflags="$(VERSION_LDFLAGS)" -o bin/$(APP_NAME)-${VERSION}-darwin-amd64
	CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go build -ldflags="$(VERSION_LDFLAGS)" -o bin/$(APP_NAME)-${VERSION}-darwin-arm64
	CGO_ENABLED=0 GOOS=windows GOARCH=amd64 go build -ldflags="$(VERSION_LDFLAGS)" -o bin/$(APP_NAME)-${VERSION}-windows-amd64.exe

release-checksums: ## generates checksums for existing binaries of VERSION; upload manually with the release
	cd bin && if command -v sha256sum >/dev/null 2>&1; then sha256sum $(APP_NAME)-$(VERSION)-* > checksums.txt; else shasum -a 256 $(APP_NAME)-$(VERSION)-* > checksums.txt; fi

build: ## builds the application (default: playwright)
	go build -ldflags="$(VERSION_LDFLAGS)" -o bin/$(APP_NAME) .

docker: ## builds docker image with playwright (default)
	docker build -t $(APP_NAME):$(VERSION) .

clean: ## clean build artifacts
	@rm -rf bin/ tmp/
