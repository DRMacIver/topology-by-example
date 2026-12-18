---
name: "Size of compact radial R₁ spaces with countably many homeomorphisms"
kind: implication
hypotheses: [compact, radial, r1, countable-chain-condition, countable-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.QuotientCardinality.ccc_countable
---
## Statement

Every compact [radial](../properties/radial.md) [$R_1$](../properties/r1.md) space satisfying the [countable chain condition](../properties/countable-chain-condition.md)
and having [at most countably many homeomorphisms](../properties/countable-homeomorphism-group.md)
has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

The [Kolmogorov quotient has cardinality at most $\mathfrak c$](kolmogorov-compact-radial-r1-ccc-cardinality.md).
Consider the fibres of its projection.

In an infinite fibre choose countably many disjoint pairs. Swapping
any subfamily of these pairs preserves every open set and gives a
homeomorphism. This would give uncountably many homeomorphisms,
so every fibre is finite.

The [countable fibre bound](kolmogorov-countable-fibres-cardinality.md)
now gives $|X|\le \mathfrak c$. $\blacksquare$
