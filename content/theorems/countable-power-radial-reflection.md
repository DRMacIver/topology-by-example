---
name: Radiality reflected by countable powers
kind: transfer
operator: countable-power
clauses:
- - ~result.radial
  - arg1.radial
status: lean
lean: TopologyByExample.Factors.Power.radial
lean_proof: fun _ ↦ TopologyByExample.Factors.Power.radial
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is [radial](../properties/radial.md), then $X$ is radial.

## Proof

Use the [embedding by constant sequences](countable-power-diagonal-embedding.md) to identify $X$ with a subspace of $X^{\mathbb N}$. For a point of the subspace closure of $A\subseteq X$, take a well-ordered net in $A$ converging to that point in the power. The same net converges there in the subspace topology. $\blacksquare$
