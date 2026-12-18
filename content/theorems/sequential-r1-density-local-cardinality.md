---
name: "Size of sequential R₁ spaces with local countability"
kind: implication
hypotheses: [sequential, r1, density-at-most-c, locally-countable]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.QuotientCardinality.sequential_local
---
## Statement

Every [locally countable](../properties/locally-countable.md) [sequential](../properties/sequential.md) [$R_1$](../properties/r1.md) space of [density at most $\mathfrak c$](../properties/density-at-most-c.md)
has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

The [Kolmogorov quotient has cardinality at most $\mathfrak c$](kolmogorov-sequential-r1-density-cardinality.md).
Consider the fibres of its projection.

Every neighbourhood contains the whole fibre of its centre. A countable
neighbourhood therefore gives a countable bound on that fibre.

The [countable fibre bound](kolmogorov-countable-fibres-cardinality.md)
now gives $|X|\le \mathfrak c$. $\blacksquare$
