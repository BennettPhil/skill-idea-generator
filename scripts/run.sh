#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: run.sh [OPTIONS]"
  echo ""
  echo "Generate random project ideas."
  echo ""
  echo "Options:"
  echo "  --count N        Number of ideas to generate (default: 1)"
  echo "  --domain DOMAIN  Filter by domain: devtools, data, security, web, infra"
  echo "  --format FORMAT  Output format: text (default), json"
  echo "  --seed N         Random seed for reproducibility"
  echo "  --help           Show this help"
}

COUNT=1
DOMAIN=""
FORMAT="text"
SEED=""

while [ $# -gt 0 ]; do
  case "$1" in
    --help) usage; exit 0 ;;
    --count) COUNT="$2"; shift 2 ;;
    --domain) DOMAIN="$2"; shift 2 ;;
    --format) FORMAT="$2"; shift 2 ;;
    --seed) SEED="$2"; shift 2 ;;
    *) echo "Unknown option: $1" >&2; exit 1 ;;
  esac
done

python3 -c "
import random, json, sys

seed = '$SEED'
if seed:
    random.seed(int(seed))

domain_filter = '$DOMAIN'
count = $COUNT
fmt = '$FORMAT'

domains = {
    'devtools': {
        'subjects': ['CLI tool', 'script', 'linter', 'formatter', 'code generator', 'REPL', 'debugger'],
        'objects': ['source code', 'config files', 'log output', 'error messages', 'stack traces', 'git history', 'dependencies'],
        'complexity': ['simple', 'moderate', 'moderate']
    },
    'data': {
        'subjects': ['pipeline', 'converter', 'validator', 'parser', 'aggregator', 'visualizer', 'profiler'],
        'objects': ['CSV files', 'JSON documents', 'database schemas', 'API responses', 'time-series data', 'markdown tables', 'spreadsheets'],
        'complexity': ['moderate', 'moderate', 'complex']
    },
    'security': {
        'subjects': ['scanner', 'auditor', 'checker', 'monitor', 'detector', 'analyzer', 'reporter'],
        'objects': ['passwords', 'API keys', 'file permissions', 'network traffic', 'dependencies', 'environment variables', 'access logs'],
        'complexity': ['moderate', 'complex', 'complex']
    },
    'web': {
        'subjects': ['scraper', 'generator', 'tester', 'crawler', 'monitor', 'optimizer', 'proxy'],
        'objects': ['web pages', 'REST APIs', 'HTML forms', 'HTTP headers', 'cookies', 'URLs', 'sitemaps'],
        'complexity': ['simple', 'moderate', 'complex']
    },
    'infra': {
        'subjects': ['provisioner', 'deployer', 'monitor', 'backup tool', 'health checker', 'rotator', 'migrator'],
        'objects': ['containers', 'cloud resources', 'DNS records', 'SSL certificates', 'cron jobs', 'log streams', 'service configs'],
        'complexity': ['moderate', 'complex', 'complex']
    }
}

actions = ['that analyzes', 'that validates', 'that transforms', 'that generates', 'that monitors',
           'that detects issues in', 'that converts', 'that summarizes', 'that cleans up',
           'that automates management of', 'that visualizes', 'that compares']

audiences = ['for developers', 'for DevOps engineers', 'for team leads', 'for open source maintainers',
             'for security engineers', 'for data engineers', 'for solo developers']

selected_domains = [domain_filter] if domain_filter and domain_filter in domains else list(domains.keys())

ideas = []
for _ in range(count):
    dom_name = random.choice(selected_domains)
    dom = domains[dom_name]
    subject = random.choice(dom['subjects'])
    obj = random.choice(dom['objects'])
    action = random.choice(actions)
    audience = random.choice(audiences)
    complexity = random.choice(dom['complexity'])

    prompt = f'A {subject} {action} {obj} {audience}'
    idea = {
        'prompt': prompt,
        'domain': dom_name,
        'complexity': complexity
    }
    ideas.append(idea)

if fmt == 'json':
    print(json.dumps(ideas if count > 1 else ideas[0], indent=2))
else:
    for idea in ideas:
        print(f'{idea[\"prompt\"]}')
        print(f'  Domain: {idea[\"domain\"]} | Complexity: {idea[\"complexity\"]}')
        print()
"
