---
name: "Size of sequential R₁ spaces with a countable dispersion set"
kind: implication
hypotheses: [sequential, r1, density-at-most-c, has-countable-dispersion-set]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.QuotientCardinality.sequential_dispersion
---
## Statement

Every [sequential](../properties/sequential.md) [$R_1$](../properties/r1.md) space of [density at most $\mathfrak c$](../properties/density-at-most-c.md)
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

The [Kolmogorov quotient has cardinality at most $\mathfrak c$](kolmogorov-sequential-r1-density-cardinality.md).
Consider the fibres of its projection.

Each fibre has at most one point outside the dispersion set, since
any two distinct points of the fibre form a connected pair. Thus
each fibre is at most countable.

The [countable fibre bound](kolmogorov-countable-fibres-cardinality.md)
now gives $|X|\le \mathfrak c$. $\blacksquare$
