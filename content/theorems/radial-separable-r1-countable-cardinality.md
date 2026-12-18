---
name: "Size of separable radial R₁ spaces with countably many homeomorphisms"
kind: implication
hypotheses: [radial, separable, r1, countable-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.QuotientCardinality.radial_countable
---
## Statement

Every separable [radial](../properties/radial.md) [$R_1$](../properties/r1.md) space
with [at most countably many homeomorphisms](../properties/countable-homeomorphism-group.md)
has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

The [Kolmogorov quotient has cardinality at most $\mathfrak c$](kolmogorov-radial-separable-r1-cardinality.md).
Consider the fibres of its projection.

In an infinite fibre choose countably many disjoint pairs. Swapping
any subfamily of these pairs preserves every open set and gives a
homeomorphism. This would give uncountably many homeomorphisms,
so every fibre is finite.

The [countable fibre bound](kolmogorov-countable-fibres-cardinality.md)
now gives $|X|\le \mathfrak c$. $\blacksquare$
