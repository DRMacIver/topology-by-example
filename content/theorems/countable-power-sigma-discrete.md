---
name: "σ-discreteness of countable powers"
kind: transfer
operator: countable-power
clauses:
  - [~result.sigma-discrete, arg1.subsingleton]
  - [~arg1.subsingleton, result.sigma-discrete]
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.power_iff
lean_proof: "⟨fun h ↦ TopologyByExample.SigmaDiscreteSpace.power_iff.mp h, fun h ↦ TopologyByExample.SigmaDiscreteSpace.power_iff.mpr h⟩"
---
## Statement

The [countable power](../operators/countable-power.md) of $X$
is [σ-discrete](../properties/sigma-discrete.md) if and only if $X$ has
[at most one point](../properties/subsingleton.md).

## Proof

A power of a space with at most one point is discrete.
Conversely, if $X$ has at least two points, there is a
[continuous injection](countable-power-cantor-injection.md)
of the Cantor set into the power. If the power were σ-discrete,
[the same would hold](continuous-injection-sigma-discrete.md) for the Cantor
set, which is [impossible](sigma-discrete-implies-no-cantor.md). $\blacksquare$
