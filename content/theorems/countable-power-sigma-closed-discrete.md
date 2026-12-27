---
name: "σ-closed-discreteness of countable powers"
kind: transfer
operator: countable-power
clauses:
  - [~result.sigma-closed-discrete, arg1.subsingleton]
  - [~arg1.subsingleton, result.sigma-closed-discrete]
status: lean
lean: TopologyByExample.SigmaClosedDiscreteSpace.power_iff
lean_proof: "⟨fun h ↦ TopologyByExample.SigmaClosedDiscreteSpace.power_iff.mp h, fun h ↦ TopologyByExample.SigmaClosedDiscreteSpace.power_iff.mpr h⟩"
---
## Statement

The [countable power](../operators/countable-power.md) of $X$
is [σ-closed-discrete](../properties/sigma-closed-discrete.md) if and only if $X$ has
[at most one point](../properties/subsingleton.md).

## Proof

A power of a space with at most one point is discrete.
Conversely, if the power is σ-closed-discrete, it is
[σ-discrete](sigma-closed-discrete-implies-sigma-discrete.md). Apply the
[criterion for σ-discrete powers](countable-power-sigma-discrete.md). $\blacksquare$
