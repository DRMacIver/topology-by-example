---
name: "Size of separable R₁ spaces with a countable dispersion set"
kind: implication
hypotheses: [separable, r1, has-countable-dispersion-set]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.QuotientCardinality.separable_dispersion
---
## Statement

Every separable [$R_1$](../properties/r1.md) space
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

The [Kolmogorov quotient has cardinality at most $2^{\mathfrak c}$](kolmogorov-separable-r1-cardinality.md).
Consider the fibres of its projection.

Each fibre has at most one point outside the dispersion set, since
any two distinct points of the fibre form a connected pair. Thus
each fibre is at most countable.

The [countable fibre bound](kolmogorov-countable-fibres-cardinality.md)
now gives $|X|\le 2^{\mathfrak c}$. $\blacksquare$
