---
name: 'Countably compact subsets of pseudoradial spaces with unique limits'
kind: general
concerns:
  properties: [unique-sequential-limits, pseudoradial, countably-compact, sequentially-compact]
status: lean
lean: TopologyByExample.FanTightness.ClosedSequences.seqCompact
---
## Statement

In a [pseudoradial](../properties/pseudoradial.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md),
every [countably compact](../properties/countably-compact.md) subset
is [sequentially compact](../properties/sequentially-compact.md).

## Proof

Let $A$ be countably compact. A sequence in $A$ has a cluster
point in $A$, so some subsequence
[converges in the ambient space](pseudoradial-cluster-subsequence.md).
Now apply countable compactness to this subsequence. It too has a
cluster point in $A$. Since
[converging sequences with their limits are closed](pseudoradial-us-closed-sequences.md),
this cluster point [equals the limit](closed-sequences-cluster-points.md).
Hence the subsequence converges in $A$. $\blacksquare$
