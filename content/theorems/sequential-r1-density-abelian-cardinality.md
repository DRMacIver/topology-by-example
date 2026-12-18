---
name: "Size of sequential R₁ spaces with an abelian homeomorphism group"
kind: implication
hypotheses: [sequential, r1, density-at-most-c, abelian-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.QuotientCardinality.sequential_abelian
---
## Statement

Every [sequential](../properties/sequential.md) [$R_1$](../properties/r1.md) space of [density at most $\mathfrak c$](../properties/density-at-most-c.md)
with an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

The [Kolmogorov quotient has cardinality at most $\mathfrak c$](kolmogorov-sequential-r1-density-cardinality.md).
Consider the fibres of its projection.

Three distinct points in one fibre would support two transpositions
that fail to commute. Both preserve every open set, so they are
homeomorphisms. Thus each fibre has at most two points.

The [countable fibre bound](kolmogorov-countable-fibres-cardinality.md)
now gives $|X|\le \mathfrak c$. $\blacksquare$
