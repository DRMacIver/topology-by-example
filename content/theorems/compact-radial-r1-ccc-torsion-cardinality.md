---
name: "Size of compact radial R₁ spaces with a torsion homeomorphism group"
kind: implication
hypotheses: [compact, radial, r1, countable-chain-condition, torsion-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.QuotientCardinality.ccc_torsion
---
## Statement

Every compact [radial](../properties/radial.md) [$R_1$](../properties/r1.md) space satisfying the [countable chain condition](../properties/countable-chain-condition.md)
and having a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

The [Kolmogorov quotient has cardinality at most $\mathfrak c$](kolmogorov-compact-radial-r1-ccc-cardinality.md).
Consider the fibres of its projection.

An infinite fibre would contain a sequence of distinct points indexed
by the integers. Shifting these points by one and fixing all other
points preserves every open set and has infinite order. Thus each
fibre is finite.

The [countable fibre bound](kolmogorov-countable-fibres-cardinality.md)
now gives $|X|\le \mathfrak c$. $\blacksquare$
