---
name: "The cofinite-point extension and resolvability"
kind: transfer
operator: cofinite-point
clauses:
  - [~result.resolvable, arg1.resolvable]
  - [~result.resolvable, ~arg1.finite]
  - [~arg1.resolvable, arg1.finite, result.resolvable]
status: lean
lean: TopologyByExample.CofinitePoint.resolvable_iff
lean_proof: "⟨fun h ↦ (TopologyByExample.CofinitePoint.resolvable_iff.mp h).1, fun h ↦ (TopologyByExample.CofinitePoint.resolvable_iff.mp h).2, fun h ↦ or_iff_not_imp_left.mpr fun hn ↦ TopologyByExample.CofinitePoint.resolvable_iff.mpr ⟨h, hn⟩⟩"
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md)
of $X$ is [resolvable](../properties/resolvable.md) if and only if
$X$ is [infinite](../properties/finite.md) and resolvable.

## Proof

The extra point is isolated precisely when the original space
is finite. An isolated point belongs to every dense
set, precluding two disjoint dense sets. Otherwise the original
space is an open dense subspace. Disjoint dense sets in the
extension restrict to disjoint dense sets in this open subspace,
and dense subsets of the subspace remain dense in the extension. $\blacksquare$
