---
name: "Weak σ-discreteness of countable powers"
kind: transfer
operator: countable-power
clauses:
  - [~result.weakly-sigma-discrete, arg1.subsingleton]
  - [~arg1.subsingleton, result.weakly-sigma-discrete]
status: lean
lean: TopologyByExample.WeaklySigmaDiscreteSpace.power_iff
lean_proof: "⟨fun h ↦ TopologyByExample.WeaklySigmaDiscreteSpace.power_iff.mp h, fun h ↦ TopologyByExample.WeaklySigmaDiscreteSpace.power_iff.mpr h⟩"
---
## Statement

The [countable power](../operators/countable-power.md) of $X$
is [weakly σ-discrete](../properties/weakly-sigma-discrete.md) if and only if $X$ has
[at most one point](../properties/subsingleton.md).

## Proof

A power of a space with at most one point is discrete.
Conversely, if the power is weakly σ-discrete, it is
[σ-discrete](weakly-sigma-discrete-implies-sigma-discrete.md). Apply the
[criterion for σ-discrete powers](countable-power-sigma-discrete.md). $\blacksquare$
