---
name: Contractibility reflected by countable powers
kind: transfer
operator: countable-power
clauses:
- - ~result.contractible
  - arg1.contractible
status: lean
lean: TopologyByExample.Factors.Power.contractible
lean_proof: fun _ ↦ TopologyByExample.Factors.Power.contractible
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is [contractible](../properties/contractible.md), then $X$ is contractible.

## Proof

Include $X$ as the constant sequences, apply a contraction of the power, and project onto the zeroth coordinate. This gives a homotopy from the identity of $X$ to a constant map. $\blacksquare$
