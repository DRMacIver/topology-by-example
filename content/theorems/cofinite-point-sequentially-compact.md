---
name: Every cofinite-point extension is sequentially compact
kind: transfer
operator: cofinite-point
clauses:
  - [result.sequentially-compact]
status: lean
lean: TopologyByExample.CofinitePoint.sequentiallyCompact
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ is [sequentially compact](../properties/sequentially-compact.md) for every space $X$.

## Proof

If a value occurs infinitely often, choose a constant subsequence. Otherwise the sequence eventually avoids each finite set, so it converges to the new point. $\blacksquare$
