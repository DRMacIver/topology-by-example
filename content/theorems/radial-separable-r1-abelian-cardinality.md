---
name: "Size of separable radial R₁ spaces with an abelian homeomorphism group"
kind: implication
hypotheses: [radial, separable, r1, abelian-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.QuotientCardinality.radial_abelian
---
## Statement

Let $X$ be a separable radial $R_1$ space.
Suppose $X$ has an abelian homeomorphism group.
Then $X$ has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

The [Kolmogorov quotient has cardinality at most $\mathfrak c$](kolmogorov-radial-separable-r1-cardinality.md).
Consider the fibres of its projection.

Three distinct points in one fibre would support two transpositions
that fail to commute. Both preserve every open set, so they are
homeomorphisms. Thus each fibre has at most two points.

The [countable fibre bound](kolmogorov-countable-fibres-cardinality.md)
now gives $|X|\le \mathfrak c$. $\blacksquare$
