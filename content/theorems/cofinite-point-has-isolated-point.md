---
name: Isolated points in a cofinite-point extension
kind: transfer
operator: cofinite-point
clauses:
  - [~arg1.has-isolated-point, result.has-isolated-point]
  - [~result.has-isolated-point, arg1.finite, arg1.has-isolated-point]
  - [~arg1.finite, result.has-isolated-point]
lean_proof: >-
  ⟨fun _ ↦ TopologyByExample.CofinitePoint.isolated,
  fun h ↦ or_iff_not_imp_left.mpr (fun hn ↦ by
  have : Infinite X := ⟨hn⟩; exact TopologyByExample.CofinitePoint.reflectIsolated h),
  fun h ↦ TopologyByExample.CofinitePoint.isolatedPoint_of_finite h⟩
status: lean
lean: TopologyByExample.CofinitePoint.isolated
---
## Statement

Every [isolated point](../properties/has-isolated-point.md) of $X$ remains
isolated in the [cofinite-point extension](../operators/cofinite-point.md) $E(X)$. The new point is isolated precisely when $X$ is finite.

## Proof

The original space is open and the neighbourhoods of the new point have
finite complement. The singleton consisting of the new point has empty
trace on $X$, so is open exactly when its complement is finite. $\blacksquare$
