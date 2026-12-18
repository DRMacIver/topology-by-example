---
name: "Size of sequential R₁ spaces with a torsion homeomorphism group"
kind: implication
hypotheses: [sequential, r1, density-at-most-c, torsion-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.QuotientCardinality.sequential_torsion
---
## Statement

Every [sequential](../properties/sequential.md) [$R_1$](../properties/r1.md) space of [density at most $\mathfrak c$](../properties/density-at-most-c.md)
with a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

The [Kolmogorov quotient has cardinality at most $\mathfrak c$](kolmogorov-sequential-r1-density-cardinality.md).
Consider the fibres of its projection.

An infinite fibre would contain a sequence of distinct points indexed
by the integers. Shifting these points by one and fixing all other
points preserves every open set and has infinite order. Thus each
fibre is finite.

The [countable fibre bound](kolmogorov-countable-fibres-cardinality.md)
now gives $|X|\le \mathfrak c$. $\blacksquare$
