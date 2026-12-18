---
name: "Size of sequential R₁ spaces with an abelian homeomorphism group"
kind: implication
hypotheses: [sequential, r1, density-at-most-c, abelian-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.QuotientCardinality.sequential_abelian
---
## Statement

Let $X$ be a sequential $R_1$ space of density at most $\mathfrak c$.
Suppose $X$ has an abelian homeomorphism group.
Then $X$ has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

The [Kolmogorov quotient has cardinality at most $\mathfrak c$](kolmogorov-sequential-r1-density-cardinality.md).
Consider the fibres of its projection.

Three distinct points in one fibre would support two transpositions
that fail to commute. Both preserve every open set, so they are
homeomorphisms. Thus each fibre has at most two points.

The [countable fibre bound](kolmogorov-countable-fibres-cardinality.md)
now gives $|X|\le \mathfrak c$. $\blacksquare$
