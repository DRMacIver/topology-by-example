---
name: "The Q-space property of countable powers"
kind: transfer
operator: countable-power
clauses:
  - [~result.every-subset-gdelta, arg1.subsingleton]
  - [~arg1.subsingleton, result.every-subset-gdelta]
status: lean
lean: TopologyByExample.EverySubsetGDelta.power_iff
lean_proof: "⟨fun h ↦ TopologyByExample.EverySubsetGDelta.power_iff.mp h, fun h ↦ TopologyByExample.EverySubsetGDelta.power_iff.mpr h⟩"
---
## Statement

The [countable power](../operators/countable-power.md) of $X$
is [a Q-space](../properties/every-subset-gdelta.md) if and only if $X$ has
[at most one point](../properties/subsingleton.md).

## Proof

A power of a space with at most one point is discrete.
Conversely, if $X$ has at least two points, there is a
[continuous injection](countable-power-cantor-injection.md)
of the Cantor set into the power. If the power were a Q-space,
[the same would hold](continuous-injections-every-subset-gdelta.md) for the Cantor
set, which is [impossible](every-subset-gdelta-implies-no-cantor.md). $\blacksquare$
