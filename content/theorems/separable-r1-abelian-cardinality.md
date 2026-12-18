---
name: "Size of separable R₁ spaces with an abelian homeomorphism group"
kind: implication
hypotheses: [separable, r1, abelian-homeomorphism-group]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.QuotientCardinality.separable_abelian
---
## Statement

Every separable [$R_1$](../properties/r1.md) space
with an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

The [Kolmogorov quotient has cardinality at most $2^{\mathfrak c}$](kolmogorov-separable-r1-cardinality.md).
Consider the fibres of its projection.

Three distinct points in one fibre would support two transpositions
that fail to commute. Both preserve every open set, so they are
homeomorphisms. Thus each fibre has at most two points.

The [countable fibre bound](kolmogorov-countable-fibres-cardinality.md)
now gives $|X|\le 2^{\mathfrak c}$. $\blacksquare$
