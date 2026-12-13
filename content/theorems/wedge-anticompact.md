---
name: Anticompactness and closed-point wedges
kind: transfer
operator: wedge
lean_universe: shared
clauses:
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~arg1.anticompact
  - ~arg2.anticompact
  - result.anticompact
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~result.anticompact
  - arg1.anticompact
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~result.anticompact
  - arg2.anticompact
status: lean
lean: TopologyByExample.Factors.ClosedCover.anti_iff
lean_proof: ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).anti_iff.mpr ⟨hx,hy⟩,
  fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).anti_iff.mp h).1, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge
  (X := X) (Y := Y)).anti_iff.mp h).2⟩
---
## Statement

Suppose $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md). The [closed-point wedge](../operators/wedge.md) $X\vee Y$ is [anticompact](../properties/anticompact.md) if and only if both $X$ and $Y$ are anticompact.

## Proof

The two summands are closed subspaces covering the whole space. Anticompactness passes to subspaces, since compact subsets stay compact under inclusion. Conversely a compact set intersects each closed summand in a compact subset. If these two intersections are finite so is the original set. $\blacksquare$
