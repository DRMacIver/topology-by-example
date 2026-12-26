# Evaluations

This directory stores versioned, immutable evaluation datasets published on the
Topology by Example site under `/evaluations/`.

Each dataset lives in `evaluations/<slug>/` with:

- `dataset.yaml` — dataset metadata, license, canary GUID, archive contents, and
  versioned release entries (including SHA-256 checksums and question counts).
- `page.md` — reader-facing overview rendered at `/evaluations/<slug>/`.
- `releases/<tarball>.tar.gz` — immutable deterministic release archive.

Published release archives under `evaluations/*/releases/` are never modified
or deleted after publication; revisions ship as a new semver archive. The archive
contains only clean evaluation artifacts (`README.md`, `LICENSE`, `CITATION.bib`,
`CANARY.txt`, `manifest.json`, `properties.json`, `questions.jsonl`,
`questions.csv`) — no internal mining diagnostics, certificates, or audit ratings.

Validation and immutability checks:

```sh
uv run python -m topology_by_example.evaluations --check
uv run python -m topology_by_example.evaluations --check-releases --base origin/main
```
