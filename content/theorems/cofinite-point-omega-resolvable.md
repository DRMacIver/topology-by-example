---
name: "The cofinite-point extension and ω-resolvability"
kind: transfer
operator: cofinite-point
clauses:
  - [~result.omega-resolvable, arg1.omega-resolvable]
  - [~result.omega-resolvable, ~arg1.finite]
  - [~arg1.omega-resolvable, arg1.finite, result.omega-resolvable]
status: lean
lean: TopologyByExample.CofinitePoint.omegaResolvable_iff
lean_proof: "⟨fun h ↦ (TopologyByExample.CofinitePoint.omegaResolvable_iff.mp h).1, fun h ↦ (TopologyByExample.CofinitePoint.omegaResolvable_iff.mp h).2, fun h ↦ or_iff_not_imp_left.mpr fun hn ↦ TopologyByExample.CofinitePoint.omegaResolvable_iff.mpr ⟨h, hn⟩⟩"
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md)
of $X$ is [ω-resolvable](../properties/omega-resolvable.md) if and only if
$X$ is [infinite](../properties/finite.md) and ω-resolvable.

## Proof

The extra point is isolated precisely when the original space
is finite. An isolated point belongs to every dense
set, precluding two disjoint dense sets. Otherwise the original
space is an open dense subspace. Disjoint dense sets in the
extension restrict to disjoint dense sets in this open subspace,
and dense subsets of the subspace remain dense in the extension. $\blacksquare$
