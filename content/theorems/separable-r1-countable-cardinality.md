---
name: "Size of separable R₁ spaces with countably many homeomorphisms"
kind: implication
hypotheses: [separable, r1, countable-homeomorphism-group]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.QuotientCardinality.separable_countable
---
## Statement

Let $X$ be a separable $R_1$ space.
Suppose $X$ has at most countably many homeomorphisms.
Then $X$ has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

The [Kolmogorov quotient has cardinality at most $2^{\mathfrak c}$](kolmogorov-separable-r1-cardinality.md).
Consider the fibres of its projection.

In an infinite fibre choose countably many disjoint pairs. Swapping
any subfamily of these pairs preserves every open set and gives a
homeomorphism. This would give uncountably many homeomorphisms,
so every fibre is finite.

The [countable fibre bound](kolmogorov-countable-fibres-cardinality.md)
now gives $|X|\le 2^{\mathfrak c}$. $\blacksquare$
