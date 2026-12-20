---
name: Countable pseudocharacter of a cofinite-point extension
kind: transfer
operator: cofinite-point
clauses:
  - [~result.gdelta-points, arg1.countable]
  - [~result.gdelta-points, arg1.t1]
  - [~arg1.countable, ~arg1.t1, result.gdelta-points]
status: lean
lean: TopologyByExample.CofinitePoint.gdeltaPoints_iff
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.CofinitePoint.gdeltaPoints_iff.mp h).1,
  fun h ↦ (TopologyByExample.CofinitePoint.gdeltaPoints_iff.mp h).2,
  fun hc ht ↦ TopologyByExample.CofinitePoint.gdeltaPoints_iff.mpr ⟨hc, ht⟩⟩
---
## Statement

Every singleton of the [cofinite-point extension](../operators/cofinite-point.md)
$E(X)$ is a [$G_\delta$](../properties/gdelta-points.md) if and only
if $X$ is [countable](../properties/countable.md) and
[$T_1$](../properties/t1.md).

## Proof

*From the space to the extension.* If $X$ is countable and $T_1$ then
the extension is [countable](cofinite-point-countable.md) and
[$T_1$](cofinite-point-t1.md). Each singleton is the intersection of
the complements of all other singletons.

*From the extension to the space.* If every singleton in the extension
is a $G_\delta$, the [extension is $T_1$](gdelta-points-implies-t1.md)
and so is [the subspace $X$](cofinite-point-t1.md). The singleton of
the new point is the intersection of countably many open neighbourhoods. Their complements
are finite and cover $X$. $\blacksquare$
