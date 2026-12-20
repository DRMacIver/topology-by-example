---
name: Closedness of sequentially compact sets with unique limits
kind: general
concerns:
  properties: [sequential, unique-sequential-limits, sequentially-compact]
status: lean
lean: TopologyByExample.isClosed_of_isSeqCompact_unique
---
## Statement

In a [sequential space](../properties/sequential.md) with
[unique sequential limits](../properties/unique-sequential-limits.md),
every [sequentially compact](../properties/sequentially-compact.md)
subset is closed.

## Proof

Let $x_n$ belong to the subset and converge to $x$. A subsequence
converges to a point $y$ of the subset. It also converges to $x$,
so $x=y$. The subset contains all its sequential limits, and
sequentiality gives closedness. $\blacksquare$
