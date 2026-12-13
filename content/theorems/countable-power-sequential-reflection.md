---
name: Sequentiality reflected by countable powers
kind: transfer
operator: countable-power
clauses:
- - ~result.sequential
  - arg1.sequential
status: lean
lean: TopologyByExample.Factors.Power.sequential
lean_proof: fun _ ↦ TopologyByExample.Factors.Power.sequential
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is [sequential](../properties/sequential.md), then $X$ is sequential.

## Proof

Let $A$ be sequentially closed in $X$. Its preimage under evaluation at zero is sequentially closed because evaluation is continuous. Thus this preimage is closed in the power. Pulling it back along the continuous constant-sequence map shows that $A$ is closed. $\blacksquare$
