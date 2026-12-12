---
name: The Baire property reflected by countable powers
kind: transfer
operator: countable-power
clauses:
- - ~result.baire
  - arg1.baire
status: lean
lean: TopologyByExample.Factors.Power.baire
lean_proof: fun _ ↦ TopologyByExample.Factors.Power.baire
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is [a Baire space](../properties/baire.md), then $X$ is a Baire space.

## Proof

Evaluation at zero is a continuous open surjection. Inverse images of dense open sets are then dense and open. Given a countable family of dense open sets in $X$, the intersection of their inverse images is dense in the power, and its image is dense in $X$ and contained in the original intersection. $\blacksquare$
