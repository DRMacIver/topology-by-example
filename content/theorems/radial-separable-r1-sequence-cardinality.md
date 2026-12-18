---
name: "Size of separable radial R₁ spaces with no nontrivial convergent sequence"
kind: implication
hypotheses: [radial, separable, r1, ~has-nontrivial-convergent-sequence]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.QuotientCardinality.radial_sequence
---
## Statement

Every separable [radial](../properties/radial.md) [$R_1$](../properties/r1.md) space
with no [nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

The [Kolmogorov quotient has cardinality at most $\mathfrak c$](kolmogorov-radial-separable-r1-cardinality.md).
Consider the fibres of its projection.

Every sequence inside a fibre converges to every point of the fibre.
An infinite fibre would admit an injective sequence, so all fibres
are finite.

The [countable fibre bound](kolmogorov-countable-fibres-cardinality.md)
now gives $|X|\le \mathfrak c$. $\blacksquare$
