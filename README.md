# tool-rerport-
# Cyberhunt

**Cyberhunt** is a modular Python-based automated reconnaissance and vulnerability scanning tool created by **Forhad**. It accepts a domain, subdomain, URL, or IP address, performs attack-surface discovery, crawls endpoints, extracts parameters and JavaScript files, runs safe custom checks, integrates **Nikto** and **Nuclei**, and generates a structured JSON report plus a dark hacker-themed HTML report.

> ⚠️ **Authorized testing only:** Use Cyberhunt only on systems you own, manage, or have explicit permission to test. Do not use this tool for unauthorized scanning, destructive exploitation, denial-of-service, or privacy-invasive activity.

---

## Features

- CLI-based execution
- Modular Python architecture
- Target normalization for domains, subdomains, URLs, and IPs
- DNS record collection
- Subdomain discovery with built-in or custom wordlist
- Async TCP port scanning
- HTTP/HTTPS probing
- HTTP header collection
- Technology fingerprinting
- Recursive crawler
- URL, parameter, form, and JavaScript extraction
- Interesting endpoint discovery
- Safe custom vulnerability checks
- Nikto integration
- Nuclei integration
- Severity normalization and deduplication
- Clean Rich-powered terminal output
- JSON report generation
- Dark cyber-themed HTML report
- Docker support
- GitHub-ready structure

---

## Project Structure

```text
Cyberhunt/
├── Cyberhunt/
│   ├── cli.py
│   ├── core/
│   ├── recon/
│   ├── crawler/
│   ├── scanners/
│   ├── report/
│   └── data/
├── tests/
├── examples/
├── reports/
├── setup.py
├── requirements.txt
├── Dockerfile
├── docker-compose.yml
└── README.md
```

---

## Installation

### 1. Clone the repository

```bash
git clone https://github.com/YOUR_USERNAME/Cyberhunt.git
cd Cyberhunt
```

### 2. Create a virtual environment

```bash
python -m venv .venv
```

Linux/macOS:

```bash
source .venv/bin/activate
```

Windows PowerShell:

```powershell
.venv\Scripts\Activate.ps1
```

### 3. Install Cyberhunt

```bash
pip install -r requirements.txt
pip install -e .
```

### 4. Check installation

```bash
Cyberhunt --help
Cyberhunt tools-check
```

---

## Optional External Tools

Cyberhunt works without these tools, but full assignment functionality requires them.

### Nuclei

```bash
go install -v github.com/projectdiscovery/nuclei/v3/cmd/nuclei@latest
```

Then update templates:

```bash
nuclei -update-templates
```

### Nikto

Linux example:

```bash
git clone https://github.com/sullo/nikto.git
cd nikto/program
perl nikto.pl -Version
```

Add `nikto.pl` to your PATH, or create an alias/symlink named `nikto`.

---

## Usage

### Quick scan

```bash
Cyberhunt scan https://example.com --profile quick --i-understand
```

### Balanced scan

```bash
Cyberhunt scan https://example.com --profile balanced --i-understand
```

### Local lab scan without Nikto/Nuclei

```bash
Cyberhunt scan http://127.0.0.1:8080 --profile local-lab --no-nikto --no-nuclei --i-understand
```

### Custom crawl depth and max URLs

```bash
Cyberhunt scan https://example.com --depth 3 --max-urls 500 --i-understand
```

### Custom ports

```bash
Cyberhunt scan example.com --ports 80,443,8080,8443 --i-understand
```

### Full port range

```bash
Cyberhunt scan example.com --ports full --profile deep --i-understand
```

---

## Scan Profiles

| Profile | Purpose | Behavior |
|---|---|---|
| `quick` | Fast demo | Small crawl, common ports |
| `balanced` | Default | Moderate crawl, Nikto + Nuclei |
| `deep` | More coverage | Deeper crawl and more ports |
| `passive` | Low traffic | DNS/HTTP checks only, skips heavy scanners |
| `local-lab` | Local vulnerable labs | Faster local testing profile |

View profiles:

```bash
Cyberhunt profiles
```

---

## Report Output

Cyberhunt creates a timestamped folder under `reports/`:

```text
reports/example.com_20260517_104500/
├── report.html
├── report.json
├── urls.txt
├── parameters.json
├── js_files.txt
└── raw/
    ├── nuclei.jsonl
    └── nikto.json
```

Open the HTML report in a browser:

```bash
xdg-open reports/example.com_*/report.html
```

---

## Docker Usage

Build:

```bash
docker build -t Cyberhunt .
```

Run:

```bash
docker run --rm -v $(pwd)/reports:/app/reports Cyberhunt scan https://example.com --profile quick --i-understand
```

---

## GitHub Upload Guide

```bash
git init
git add .
git commit -m "Initial Cyberhunt release"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/Cyberhunt.git
git push -u origin main
```

---

## Safety Design

Cyberhunt includes:

- Authorization confirmation prompt
- `--i-understand` flag for scripted authorized scans
- Rate limiting
- Crawl depth limits
- Maximum URL limits
- No destructive exploitation
- No DoS features
- Safe custom checks only

---

## Author

**Forhad**

Project: Cyberhunt — Automated Reconnaissance & Vulnerability Scanner
