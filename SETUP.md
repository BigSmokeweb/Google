# How to Clone and Run

## 1. Clone the Repository

```bash
git clone https://github.com/BigSmokeweb/Google.git
cd Google
```

---

## 2. Option A: Run with Docker (Recommended)

### Web UI
```bash
docker build -t google-maps-scraper .
docker run --rm -p 8080:8080 -v "$PWD/gmapsdata:/gmapsdata" google-maps-scraper -web -data-folder /gmapsdata
```
Open **http://localhost:8080** in your browser.

### CLI Mode
Create a queries file (or use `example-queries.txt`), then run:

**Linux / macOS:**
```bash
mkdir -p output
docker run --rm \
  -v "$PWD/example-queries.txt:/queries.txt:ro" \
  -v "$PWD/output:/out" \
  google-maps-scraper \
  -input /queries.txt \
  -results /out/results.csv \
  -depth 1 \
  -exit-on-inactivity 2m
```

**Windows (PowerShell):**
```powershell
mkdir output -Force
docker run --rm `
  -v "${PWD}\example-queries.txt:/queries.txt:ro" `
  -v "${PWD}\output:/out" `
  google-maps-scraper `
  -input /queries.txt `
  -results /out/results.csv `
  -depth 1 `
  -exit-on-inactivity 2m
```

Results will be saved to `output/results.csv`.

---

## 3. Option B: Build and Run Locally with Go

Requires **Go 1.27+**.

### Build the Binary
```bash
# Linux / macOS
go build -o google-maps-scraper .

# Windows (PowerShell)
go build -o google-maps-scraper.exe .
```

### Install Playwright Browser (one-time setup for full scraping)
```bash
# Linux / macOS
PLAYWRIGHT_INSTALL_ONLY=1 ./google-maps-scraper

# Windows (PowerShell)
$env:PLAYWRIGHT_INSTALL_ONLY="1"; .\google-maps-scraper.exe
```

### Run Web UI
```bash
# Linux / macOS
./google-maps-scraper -web -data-folder webdata

# Windows (PowerShell)
.\google-maps-scraper.exe -web -data-folder webdata
```
Open **http://localhost:8080** in your browser.

### Run CLI Mode
```bash
# Linux / macOS
./google-maps-scraper -input example-queries.txt -results results.csv -depth 1 -exit-on-inactivity 2m

# Windows (PowerShell)
.\google-maps-scraper.exe -input example-queries.txt -results results.csv -depth 1 -exit-on-inactivity 2m
```
