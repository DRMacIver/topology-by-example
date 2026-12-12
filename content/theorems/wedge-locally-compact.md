---
name: Local compactness and closed-point wedges
kind: transfer
operator: wedge
lean_universe: shared
clauses:
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~arg1.locally-compact
  - ~arg2.locally-compact
  - result.locally-compact
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~result.locally-compact
  - arg1.locally-compact
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~result.locally-compact
  - arg2.locally-compact
status: lean
lean: TopologyByExample.Factors.ClosedCover.locallyCompact_iff
lean_proof: ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).locallyCompact_iff.mpr
  ⟨hx,hy⟩, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).locallyCompact_iff.mp h).1,
  fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).locallyCompact_iff.mp h).2⟩
---
## Statement

Suppose $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md). The [closed-point wedge](../operators/wedge.md) $X\vee Y$ is [locally compact](../properties/locally-compact.md) if and only if both $X$ and $Y$ are locally compact.

## Proof

The two summands are closed subspaces covering the whole space. A set is a neighbourhood of a point if it restricts to a neighbourhood there in each summand containing the point. Indeed the closure of its complement is the union of the closures of the two complementary traces, each of which misses the point by closedness of the summands or the neighbourhood condition.

If both summands are locally compact, take any neighbourhood of a point. Inside its trace on each summand containing the point choose a compact neighbourhood there. Their union is compact and is a neighbourhood inside the original one. Conversely, a relative neighbourhood in a summand is the trace of an ambient neighbourhood. Intersect a compact neighbourhood inside the latter with the closed summand to get the required compact neighbourhood in the summand. $\blacksquare$
