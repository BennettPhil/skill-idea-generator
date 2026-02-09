---
name: idea-generator
description: Generate random project ideas by combining problem domains, actions, and target audiences.
version: 0.1.0
license: Apache-2.0
---

# Idea Generator

Generate random project ideas by combining problem domains, actions, and target audiences into actionable prompts.

## Purpose

When brainstorming new tools, skills, or projects, getting started is often the hardest part. This skill generates random project ideas by combining elements from curated word lists: a problem domain (e.g., "log files", "API responses"), an action (e.g., "analyze", "transform", "validate"), and a target audience (e.g., "developers", "DevOps engineers"). The result is a concrete, actionable idea prompt.

## Instructions

1. Run `scripts/run.sh` to generate one or more random project ideas
2. Each idea includes a one-line prompt and optional context
3. Use `--count N` to generate N ideas at once (default: 1)
4. Use `--domain DOMAIN` to constrain ideas to a specific problem area
5. Use `--format json` for machine-readable output

## Inputs

- `--count N` — Number of ideas to generate (default: 1)
- `--domain DOMAIN` — Optional domain filter (e.g., "devtools", "data", "security")
- `--format FORMAT` — Output format: text (default) or json
- `--seed N` — Random seed for reproducibility

## Outputs

Each idea is a JSON object or text line with:
- `prompt` — A one-sentence project idea
- `domain` — The problem domain category
- `complexity` — Estimated complexity (simple, moderate, complex)

## Constraints

- Ideas are generated from curated word lists, not AI — they are combinatorial
- Some combinations may be nonsensical; generate multiple and filter
- The word lists can be extended by editing `scripts/run.sh`
