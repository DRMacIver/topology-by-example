---
name: The extra cofinite point cannot be the endpoint of an arc
kind: transfer
operator: cofinite-point
clauses:
  - [arg1.empty-space-property, ~result.arc-connected]
  - [arg1.finite, ~result.locally-arc-connected]
status: lean
lean: TopologyByExample.CofinitePoint.not_arcConnected
lean_proof: >-
  ⟨fun h ↦ not_nonempty_iff.mp (fun _ ↦ TopologyByExample.CofinitePoint.not_arcConnected h),
  fun h ↦ Classical.byContradiction (fun hn ↦ by
  have : Infinite X := ⟨hn⟩;
  exact TopologyByExample.CofinitePoint.not_locallyArcConnected h)⟩
---
## Statement

For nonempty $X$ the [cofinite-point extension](../operators/cofinite-point.md)
$E(X)$ is not [arc connected](../properties/arc-connected.md).
For infinite $X$ it is not even
[locally arc connected](../properties/locally-arc-connected.md).

## Proof

Suppose an arc starts at the new point $p$. Separate its endpoints by
disjoint open neighbourhoods in the arc. The one containing $p$ has
finite complement in the arc, so the other is a nonempty finite open
subset of a copy of $[0,1]$, which is impossible.

If $X$ is nonempty this prevents joining $p$ to any old point by an arc.
If $X$ is infinite every neighbourhood of $p$ contains an old point,
so none is arc connected. $\blacksquare$
