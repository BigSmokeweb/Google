# Google Maps Scraper

A Go-based Google Maps scraper that extracts business details (name, address, phone, website, rating, hours, coordinates, and optional website emails/reviews) to CSV or JSON without requiring a Google Maps API key.

## Features

- **CLI Mode**: Scrape queries from a text file into CSV or JSONL (`-json`).
- **Web UI**: Built-in web interface and REST API (`-web`) for managing jobs and downloading results.
- **Email Extraction**: Optional website crawling (`-email`) to find contact emails.
- **MCP Server**: Local stdio MCP server (`-mcp`) for AI agent integration.
- **Database & Cloud Support**: Optional PostgreSQL (`-dsn`) and AWS Lambda (`-aws-lambda`) runners.

## Quick Start

### Build from Source

Requires Go 1.27+ and Playwright Chromium:

```bash
go build -o google-maps-scraper .
./google-maps-scraper -install-playwright
```

Run a CLI scrape:

```bash
./google-maps-scraper -input example-queries.txt -results results.csv -depth 1 -exit-on-inactivity 3m
```

### Run with Docker

Build the image:

```bash
docker build -t google-maps-scraper .
```

Run CLI mode:

```bash
docker run --rm \
  -v "$PWD/example-queries.txt:/queries.txt:ro" \
  -v "$PWD/output:/out" \
  google-maps-scraper \
  -input /queries.txt \
  -results /out/results.csv \
  -depth 1 \
  -exit-on-inactivity 3m
```

Run Web UI on `http://localhost:8080`:

```bash
docker run --rm \
  -v "$PWD/gmapsdata:/gmapsdata" \
  -p 8080:8080 \
  google-maps-scraper \
  -web -data-folder /gmapsdata
```

## Common CLI Flags

| Flag | Description |
| --- | --- |
| `-input` | Path to input file with search queries (one per line) |
| `-results` | Output file path (default: `stdout`) |
| `-json` | Output JSONL instead of CSV |
| `-depth` | Maximum search scroll depth (default: `10`) |
| `-c` | Concurrency level |
| `-lang` | Google Maps language code (default: `en`) |
| `-email` | Extract emails from business websites |
| `-fast-mode` | Faster HTTP-based mode with reduced fields |
| `-web` | Start the Web UI server |
| `-addr` | Web server listen address (default: `:8080`) |
| `-data-folder` | Data directory for Web UI (default: `webdata`) |
| `-proxies` | Comma-separated proxy URLs (`http://` or `socks5://`) |
| `-exit-on-inactivity` | Exit automatically after inactivity duration (e.g. `3m`) |

Run `./google-maps-scraper -h` for the full list of options.

## Credits

This repository is a cleaned, core-only distribution based on [gosom/google-maps-scraper](https://github.com/gosom/google-maps-scraper) by [@gosom](https://github.com/gosom) and its contributors.

Licensed under the [MIT License](LICENSE).
