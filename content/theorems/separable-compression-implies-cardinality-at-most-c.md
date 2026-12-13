---
name: Spaces with a separable metrizable compression have cardinality at most $\mathfrak{c}$
kind: implication
hypotheses: [separable-compression]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.SeparableCompression.cardinality
---
## Statement

A space with a [separable metrizable compression](../properties/separable-compression.md)
has [cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md).

## Proof

The compression has a [countable base](separable-metrizable-implies-second-countable.md).
Each point is determined by the family of basic open sets containing it, since the
compression is Hausdorff. There are at most $2^{\aleph_0}$ such families. $\blacksquare$
