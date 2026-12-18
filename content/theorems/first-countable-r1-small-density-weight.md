---
name: "Weight of first-countable R₁ spaces of small density"
kind: implication
hypotheses: [first-countable, r1, density-at-most-c]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.QuotientWeight.weight_of_firstCountable
---
## Statement

A first-countable $R_1$ space of density at most $\mathfrak c$ has
[weight at most $\mathfrak c$](../properties/weight-at-most-c.md).

## Proof

First countability implies sequentiality, so the
[Kolmogorov quotient](kolmogorov-sequential-r1-density-cardinality.md)
has cardinality at most $\mathfrak c$. Since all opens are saturated,
the quotient map is open. The quotient is first countable and the
union of its countable local bases is a base of size at most
$\mathfrak c$. Pull that base back along the projection. $\blacksquare$
