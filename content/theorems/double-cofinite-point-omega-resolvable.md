---
name: "The double cofinite-point extension and ω-resolvability"
kind: transfer
operator: double-cofinite-point
clauses:
  - [~result.omega-resolvable, arg1.omega-resolvable]
  - [~result.omega-resolvable, ~arg1.finite]
  - [~arg1.omega-resolvable, arg1.finite, result.omega-resolvable]
status: lean
lean: TopologyByExample.CofinitePoint.double_omegaResolvable_iff
lean_proof: "⟨fun h ↦ (TopologyByExample.CofinitePoint.double_omegaResolvable_iff.mp h).1, fun h ↦ (TopologyByExample.CofinitePoint.double_omegaResolvable_iff.mp h).2, fun h ↦ or_iff_not_imp_left.mpr fun hn ↦ TopologyByExample.CofinitePoint.double_omegaResolvable_iff.mpr ⟨h, hn⟩⟩"
---
## Statement

The [double cofinite-point extension](../operators/double-cofinite-point.md)
of $X$ is [ω-resolvable](../properties/omega-resolvable.md) if and only if
$X$ is [infinite](../properties/finite.md) and ω-resolvable.

## Proof

Apply the [cofinite-point criterion](cofinite-point-omega-resolvable.md)
twice. Adding one point preserves and reflects infinitude. $\blacksquare$
