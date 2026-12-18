---
name: "Size of compact first-countable R₀ spaces with a torsion homeomorphism group"
kind: implication
hypotheses: [compact, first-countable, r0, torsion-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.QuotientCardinality.compact_torsion
---
## Statement

Every compact first-countable [$R_0$](../properties/r0.md) space
with a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

The [Kolmogorov quotient has cardinality at most $\mathfrak c$](kolmogorov-compact-first-countable-r0-cardinality.md).
Consider the fibres of its projection.

An infinite fibre would contain a sequence of distinct points indexed
by the integers. Shifting these points by one and fixing all other
points preserves every open set and has infinite order. Thus each
fibre is finite.

The [countable fibre bound](kolmogorov-countable-fibres-cardinality.md)
now gives $|X|\le \mathfrak c$. $\blacksquare$
