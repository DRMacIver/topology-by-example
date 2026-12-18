---
name: "Size of separable R₁ spaces with a torsion homeomorphism group"
kind: implication
hypotheses: [separable, r1, torsion-homeomorphism-group]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.QuotientCardinality.separable_torsion
---
## Statement

Every separable [$R_1$](../properties/r1.md) space
with a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

The [Kolmogorov quotient has cardinality at most $2^{\mathfrak c}$](kolmogorov-separable-r1-cardinality.md).
Consider the fibres of its projection.

An infinite fibre would contain a sequence of distinct points indexed
by the integers. Shifting these points by one and fixing all other
points preserves every open set and has infinite order. Thus each
fibre is finite.

The [countable fibre bound](kolmogorov-countable-fibres-cardinality.md)
now gives $|X|\le 2^{\mathfrak c}$. $\blacksquare$
