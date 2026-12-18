---
name: "Size of sequential R₁ spaces with no nontrivial convergent sequence"
kind: implication
hypotheses: [sequential, r1, density-at-most-c, ~has-nontrivial-convergent-sequence]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.QuotientCardinality.sequential_sequence
---
## Statement

Let $X$ be a sequential $R_1$ space of density at most $\mathfrak c$.
Suppose $X$ has no nontrivial convergent sequence.
Then $X$ has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

The [Kolmogorov quotient has cardinality at most $\mathfrak c$](kolmogorov-sequential-r1-density-cardinality.md).
Consider the fibres of its projection.

Every sequence inside a fibre converges to every point of the fibre.
An infinite fibre would admit an injective sequence, so all fibres
are finite.

The [countable fibre bound](kolmogorov-countable-fibres-cardinality.md)
now gives $|X|\le \mathfrak c$. $\blacksquare$
