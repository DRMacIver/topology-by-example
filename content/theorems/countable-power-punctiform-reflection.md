---
name: Punctiform spaces reflected by countable powers
kind: transfer
operator: countable-power
clauses:
- - ~result.punctiform
  - arg1.punctiform
status: lean
lean: TopologyByExample.Factors.Power.punctiform
lean_proof: fun _ ↦ TopologyByExample.Factors.Power.punctiform
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is [punctiform](../properties/punctiform.md), then $X$ is punctiform.

## Proof

Use the [embedding by constant sequences](countable-power-diagonal-embedding.md) to identify $X$ with a subspace of $X^{\mathbb N}$. The image of a compact connected subset is compact and connected in the power and hence contains at most one point. $\blacksquare$
