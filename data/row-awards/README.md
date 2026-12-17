# Row-Resolution Awards Ledger

Each file `<ID>.yaml` records a pinned, immutable leaderboard credit for closing
logarithmic bits of the combinatorial bounds gap on `main` (see
`src/topology_by_example/scoring.py`).

- **Rate:** `20,000` points per effective bit closed on `main`, where ZFC proofs
  and ZFC witness constructions earn 100% credit, one-sided consistency results
  earn 50% credit, SCC equivalences earn full credit for collapsed rows, and
  one-way DAG edges earn exact meta-`#SAT` fractional credit.
- **New-property cooldown (7 days):** A pull request that introduces a new
  property earns `0` points on rows split by the new property (it still earns
  100% credit for spillover resolutions projected onto pre-existing properties).
  For the first 7 days after a property's `added_date`, extra bits attributable
  to that property are linearly damped by `age_days / 7`.
- **Baseline work:** Initial infrastructure and baseline checkpoints are
  recorded with `waived: true` and `points: 0`.
