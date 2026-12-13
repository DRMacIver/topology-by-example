---
name: Weight at most $\mathfrak{c}$ reflected by countable powers
kind: transfer
operator: countable-power
clauses:
- - ~result.weight-at-most-c
  - arg1.weight-at-most-c
status: lean
lean: TopologyByExample.Factors.Power.weight
lean_proof: fun _ ↦ TopologyByExample.Factors.Power.weight
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$ has [weight at most $\mathfrak{c}$](../properties/weight-at-most-c.md), then $X$ has weight at most $\mathfrak{c}$.

## Proof

Use the [embedding by constant sequences](countable-power-diagonal-embedding.md) to identify $X$ with a subspace of $X^{\mathbb N}$. The traces of an ambient basis form a basis of no greater cardinality. $\blacksquare$
