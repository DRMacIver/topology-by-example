---
name: Semiregularity reflected by countable powers
kind: transfer
operator: countable-power
clauses:
- - ~result.semiregular
  - arg1.semiregular
status: lean
lean: TopologyByExample.Factors.Power.semiregular
lean_proof: fun _ ↦ TopologyByExample.Factors.Power.semiregular
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is [semiregular](../properties/semiregular.md), then $X$ is semiregular.

## Proof

The empty space is semiregular. Otherwise split off the zeroth coordinate to write the power as $X\times Y$ with $Y$ nonempty, and apply [reflection of semiregularity by products](product-semiregular-reflection.md). $\blacksquare$
