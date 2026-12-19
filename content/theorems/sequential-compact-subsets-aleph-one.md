---
name: Compact subsets of spaces of size $\aleph_1$ are sequentially compact
kind: general
concerns:
  properties: [cardinality-aleph-one, compact, sequentially-compact]
status: lean
lean: TopologyByExample.seqCompact_of_alephOne
---
## Statement

If $X$ has [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md),
every [compact](../properties/compact.md) subset of $X$ is
[sequentially compact](../properties/sequentially-compact.md).

## Proof

The cardinality of a compact subspace is at most $\aleph_1$. Apply
the sequential compactness theorem for
[countable compact spaces](compact-countable-implies-sequentially-compact.md)
or for [compact spaces of size $\aleph_1$](compact-aleph-one-sequentially-compact.md)
as appropriate. $\blacksquare$
