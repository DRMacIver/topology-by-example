---
name: Hereditary separability reflected by countable powers
kind: transfer
operator: countable-power
clauses:
- - ~result.hereditarily-separable
  - arg1.hereditarily-separable
status: lean
lean: TopologyByExample.Factors.Power.hereditarySeparable
lean_proof: fun _ ↦ TopologyByExample.Factors.Power.hereditarySeparable
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is [hereditarily separable](../properties/hereditarily-separable.md), then $X$ is hereditarily separable.

## Proof

Use the [embedding by constant sequences](countable-power-diagonal-embedding.md) to identify $X$ with a subspace of $X^{\mathbb N}$. Every subspace of this copy is a subspace of the ambient space, so the hereditary property passes to the copy. $\blacksquare$
