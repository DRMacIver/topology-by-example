---
name: "The $\\Delta$ property of countable powers"
kind: transfer
operator: countable-power
clauses:
  - [~result.delta-set-space, arg1.subsingleton]
  - [~arg1.subsingleton, result.delta-set-space]
status: lean
lean: TopologyByExample.DeltaSetSpace.power_iff
lean_proof: "⟨fun h ↦ TopologyByExample.DeltaSetSpace.power_iff.mp h, fun h ↦ TopologyByExample.DeltaSetSpace.power_iff.mpr h⟩"
---
## Statement

The [countable power](../operators/countable-power.md) of $X$ is a [$\Delta$-space](../properties/delta-set-space.md)
if and only if $X$ has [at most one point](../properties/subsingleton.md).

## Proof

If $X$ has at most one point, the power is a
[Q-space](countable-power-every-subset-gdelta.md), hence a
[$\Delta$-space](every-subset-gdelta-implies-delta-set-space.md).
Otherwise it admits a
[continuous injection](countable-power-cantor-injection.md) from the Cantor set.
The $\Delta$ property [pulls back](delta-set-space-continuous-injections.md)
along continuous injections, while the Cantor set
[lacks this property](delta-set-space-implies-no-cantor.md). $\blacksquare$
