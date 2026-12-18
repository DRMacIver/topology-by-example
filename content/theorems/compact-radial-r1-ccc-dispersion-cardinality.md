---
name: "Size of compact radial R₁ spaces with a countable dispersion set"
kind: implication
hypotheses: [compact, radial, r1, countable-chain-condition, has-countable-dispersion-set]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.QuotientCardinality.ccc_dispersion
---
## Statement

Every compact [radial](../properties/radial.md) [$R_1$](../properties/r1.md) space satisfying the [countable chain condition](../properties/countable-chain-condition.md)
and having a [countable dispersion set](../properties/has-countable-dispersion-set.md)
has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

The [Kolmogorov quotient has cardinality at most $\mathfrak c$](kolmogorov-compact-radial-r1-ccc-cardinality.md).
Consider the fibres of its projection.

Each fibre has at most one point outside the dispersion set, since
any two distinct points of the fibre form a connected pair. Thus
each fibre is at most countable.

The [countable fibre bound](kolmogorov-countable-fibres-cardinality.md)
now gives $|X|\le \mathfrak c$. $\blacksquare$
