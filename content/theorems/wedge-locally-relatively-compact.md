---
name: Local relative compactness and closed-point wedges
kind: transfer
operator: wedge
lean_universe: shared
clauses:
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~arg1.locally-relatively-compact
  - ~arg2.locally-relatively-compact
  - result.locally-relatively-compact
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~result.locally-relatively-compact
  - arg1.locally-relatively-compact
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~result.locally-relatively-compact
  - arg2.locally-relatively-compact
status: lean
lean: TopologyByExample.Factors.ClosedCover.locallyRelativelyCompact_iff
lean_proof: ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).locallyRelativelyCompact_iff.mpr
  ⟨hx,hy⟩, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).locallyRelativelyCompact_iff.mp
  h).1, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).locallyRelativelyCompact_iff.mp
  h).2⟩
---
## Statement

Suppose $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md). The [closed-point wedge](../operators/wedge.md) $X\vee Y$ is [locally relatively compact](../properties/locally-relatively-compact.md) if and only if both $X$ and $Y$ are locally relatively compact.

## Proof

The two summands are closed subspaces covering the whole space. A set is a neighbourhood of a point if it restricts to a neighbourhood there in each summand containing the point. Indeed the closure of its complement is the union of the closures of the two complementary traces, each of which misses the point by closedness of the summands or the neighbourhood condition.

Local relative compactness is equivalent to having a closed compact neighbourhood at every point. One can take the closure of a relatively compact open neighbourhood, or in reverse the interior of a closed compact neighbourhood, since the closure of that interior is a closed subset of the compact neighbourhood. Closed compact neighbourhoods restrict to closed compact neighbourhoods of points in closed summands. Conversely choose such neighbourhoods in all summands containing a given point. Their union is a closed compact neighbourhood in the wedge. $\blacksquare$
