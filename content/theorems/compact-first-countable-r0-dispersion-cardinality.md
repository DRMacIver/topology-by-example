---
name: "Size of compact first-countable R₀ spaces with a countable dispersion set"
kind: implication
hypotheses: [compact, first-countable, r0, has-countable-dispersion-set]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.QuotientCardinality.compact_dispersion
---
## Statement

Let $X$ be a compact first-countable $R_0$ space.
Suppose $X$ has a countable dispersion set.
Then $X$ has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

The [Kolmogorov quotient has cardinality at most $\mathfrak c$](kolmogorov-compact-first-countable-r0-cardinality.md).
Consider the fibres of its projection.

Each fibre has at most one point outside the dispersion set, since
any two distinct points of the fibre form a connected pair. Thus
each fibre is at most countable.

The [countable fibre bound](kolmogorov-countable-fibres-cardinality.md)
now gives $|X|\le \mathfrak c$. $\blacksquare$
