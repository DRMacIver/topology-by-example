---
name: Closed points reflected by countable powers
kind: transfer
operator: countable-power
clauses:
- - ~result.has-closed-point
  - arg1.has-closed-point
status: lean
lean: TopologyByExample.Factors.Power.closedPoint
lean_proof: fun _ ↦ TopologyByExample.Factors.Power.closedPoint
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$ has [a closed point](../properties/has-closed-point.md), then $X$ has a closed point.

## Proof

Let $\{u\}$ be closed in the power. The map $X\to X^{\mathbb N}$ that sets the zeroth coordinate to its input and copies all other coordinates from $u$ is continuous. The preimage of $\{u\}$ is $\{u(0)\}$, which is therefore closed. $\blacksquare$
