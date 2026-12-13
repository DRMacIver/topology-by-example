---
name: Bounds on cardinality for countable powers at $\mathfrak{c}$
kind: transfer
operator: countable-power
clauses:
- - ~result.cardinality-at-most-c
  - arg1.cardinality-at-most-c
status: lean
lean: TopologyByExample.Factors.Power.cardC
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$ has [cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md), then $X$ has cardinality at most $\mathfrak{c}$.

## Proof

Use the [embedding by constant sequences](countable-power-diagonal-embedding.md) to identify $X$ with a subspace of $X^{\mathbb N}$. An injection into the ambient space gives the same cardinal bound on its domain. $\blacksquare$
