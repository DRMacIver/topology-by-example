---
name: "The double cofinite-point extension and resolvability"
kind: transfer
operator: double-cofinite-point
clauses:
  - [~result.resolvable, arg1.resolvable]
  - [~result.resolvable, ~arg1.finite]
  - [~arg1.resolvable, arg1.finite, result.resolvable]
status: lean
lean: TopologyByExample.CofinitePoint.double_resolvable_iff
lean_proof: "⟨fun h ↦ (TopologyByExample.CofinitePoint.double_resolvable_iff.mp h).1, fun h ↦ (TopologyByExample.CofinitePoint.double_resolvable_iff.mp h).2, fun h ↦ or_iff_not_imp_left.mpr fun hn ↦ TopologyByExample.CofinitePoint.double_resolvable_iff.mpr ⟨h, hn⟩⟩"
---
## Statement

The [double cofinite-point extension](../operators/double-cofinite-point.md)
of $X$ is [resolvable](../properties/resolvable.md) if and only if
$X$ is [infinite](../properties/finite.md) and resolvable.

## Proof

Apply the [cofinite-point criterion](cofinite-point-resolvable.md)
twice. Adding one point preserves and reflects infinitude. $\blacksquare$
