---
name: "Size of compact radial R₁ spaces with an abelian homeomorphism group"
kind: implication
hypotheses: [compact, radial, r1, countable-chain-condition, abelian-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.QuotientCardinality.ccc_abelian
---
## Statement

Every compact [radial](../properties/radial.md) [$R_1$](../properties/r1.md) space satisfying the [countable chain condition](../properties/countable-chain-condition.md)
and having an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

The [Kolmogorov quotient has cardinality at most $\mathfrak c$](kolmogorov-compact-radial-r1-ccc-cardinality.md).
Consider the fibres of its projection.

Three distinct points in one fibre would support two transpositions
that fail to commute. Both preserve every open set, so they are
homeomorphisms. Thus each fibre has at most two points.

The [countable fibre bound](kolmogorov-countable-fibres-cardinality.md)
now gives $|X|\le \mathfrak c$. $\blacksquare$
