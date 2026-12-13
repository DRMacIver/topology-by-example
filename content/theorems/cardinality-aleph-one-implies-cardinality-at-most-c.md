---
name: A space of cardinality $\aleph_1$ has cardinality at most the continuum
kind: implication
hypotheses: [cardinality-aleph-one]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.CardinalityAlephOne.atMostContinuum
cross_ids:
  pi-base: [T000190]
---
## Statement

A space of [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md)
has [cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md).

## Proof

By Cantor’s theorem $\mathfrak{c} = 2^{\aleph_0} > \aleph_0$.
Since $\aleph_1$ is the least uncountable cardinal, $\aleph_1 \leq \mathfrak{c}$.
$\blacksquare$
