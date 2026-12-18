---
name: "Size of separable radial R₁ spaces with a torsion homeomorphism group"
kind: implication
hypotheses: [radial, separable, r1, torsion-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.QuotientCardinality.radial_torsion
---
## Statement

Let $X$ be a separable radial $R_1$ space.
Suppose $X$ has a torsion homeomorphism group.
Then $X$ has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

The [Kolmogorov quotient has cardinality at most $\mathfrak c$](kolmogorov-radial-separable-r1-cardinality.md).
Consider the fibres of its projection.

An infinite fibre would contain a sequence of distinct points indexed
by the integers. Shifting these points by one and fixing all other
points preserves every open set and has infinite order. Thus each
fibre is finite.

The [countable fibre bound](kolmogorov-countable-fibres-cardinality.md)
now gives $|X|\le \mathfrak c$. $\blacksquare$
