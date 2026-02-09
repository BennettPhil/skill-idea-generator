# Idea Generator

Generate random project ideas by combining problem domains, actions, and target audiences.

## Prerequisites

- Python 3.6+

## Usage

```bash
# Generate one random idea
./scripts/run.sh

# Generate 5 ideas
./scripts/run.sh --count 5

# Filter by domain
./scripts/run.sh --domain security --count 3

# JSON output
./scripts/run.sh --format json --count 3

# Reproducible output
./scripts/run.sh --seed 42
```

## Domains

- `devtools` — CLI tools, linters, formatters
- `data` — Pipelines, converters, validators
- `security` — Scanners, auditors, monitors
- `web` — Scrapers, testers, crawlers
- `infra` — Deployers, monitors, provisioners
