---
name: 'A space whose one-point compactification has cardinality $\aleph_1$'
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.cardinality-aleph-one, arg1.cardinality-aleph-one]
status: lean
lean: TopologyByExample.CardinalBounds.alephOne_of_onePoint
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md) of $X$ has [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md), then so has $X$.

## Proof

We have $|X| + 1 = \aleph_1$. So $X$ is infinite, and $|X| = |X| + 1 = \aleph_1$. $\blacksquare$
