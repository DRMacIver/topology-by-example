---
name: The KC property reflected by countable powers
kind: transfer
operator: countable-power
clauses:
- - ~result.kc-space
  - arg1.kc-space
status: lean
lean: TopologyByExample.Factors.Power.kc
lean_proof: fun _ ↦ TopologyByExample.Factors.Power.kc
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is [KC](../properties/kc-space.md), then $X$ is KC.

## Proof

Use the [embedding by constant sequences](countable-power-diagonal-embedding.md) to identify $X$ with a subspace of $X^{\mathbb N}$. A compact subset remains compact in the power and so is closed there. Taking its trace on the copy shows it is closed in $X$. $\blacksquare$
