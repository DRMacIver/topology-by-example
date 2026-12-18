---
name: "Size of separable R₁ spaces with local countability"
kind: implication
hypotheses: [separable, r1, locally-countable]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.QuotientCardinality.separable_local
---
## Statement

Every [locally countable](../properties/locally-countable.md) separable [$R_1$](../properties/r1.md) space
has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

The [Kolmogorov quotient has cardinality at most $2^{\mathfrak c}$](kolmogorov-separable-r1-cardinality.md).
Consider the fibres of its projection.

Every neighbourhood contains the whole fibre of its centre. A countable
neighbourhood therefore gives a countable bound on that fibre.

The [countable fibre bound](kolmogorov-countable-fibres-cardinality.md)
now gives $|X|\le 2^{\mathfrak c}$. $\blacksquare$
