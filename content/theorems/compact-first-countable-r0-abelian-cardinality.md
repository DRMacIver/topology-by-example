---
name: "Size of compact first-countable R₀ spaces with an abelian homeomorphism group"
kind: implication
hypotheses: [compact, first-countable, r0, abelian-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.QuotientCardinality.compact_abelian
---
## Statement

Every compact first-countable [$R_0$](../properties/r0.md) space
with an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

The [Kolmogorov quotient has cardinality at most $\mathfrak c$](kolmogorov-compact-first-countable-r0-cardinality.md).
Consider the fibres of its projection.

Three distinct points in one fibre would support two transpositions
that fail to commute. Both preserve every open set, so they are
homeomorphisms. Thus each fibre has at most two points.

The [countable fibre bound](kolmogorov-countable-fibres-cardinality.md)
now gives $|X|\le \mathfrak c$. $\blacksquare$
