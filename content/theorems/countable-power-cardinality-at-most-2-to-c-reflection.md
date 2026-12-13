---
name: Bounds on cardinality for countable powers at $2^{\mathfrak{c}}$
kind: transfer
operator: countable-power
clauses:
- - ~result.cardinality-at-most-2-to-c
  - arg1.cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.Factors.Power.cardTwoC
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$ has [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md), then $X$ has cardinality at most $2^{\mathfrak{c}}$.

## Proof

Use the [embedding by constant sequences](countable-power-diagonal-embedding.md) to identify $X$ with a subspace of $X^{\mathbb N}$. An injection into the ambient space gives the same cardinal bound on its domain. $\blacksquare$
