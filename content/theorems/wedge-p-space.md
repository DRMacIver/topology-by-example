---
name: The P-space property and closed-point wedges
kind: transfer
operator: wedge
lean_universe: shared
clauses:
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~arg1.p-space
  - ~arg2.p-space
  - result.p-space
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~result.p-space
  - arg1.p-space
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~result.p-space
  - arg2.p-space
status: lean
lean: TopologyByExample.Factors.ClosedCover.pSpace_iff
lean_proof: ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).pSpace_iff.mpr ⟨hx,hy⟩,
  fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).pSpace_iff.mp h).1, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge
  (X := X) (Y := Y)).pSpace_iff.mp h).2⟩
---
## Statement

Suppose $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md). The [closed-point wedge](../operators/wedge.md) $X\vee Y$ is [a P-space](../properties/p-space.md) if and only if both $X$ and $Y$ are P-spaces.

## Proof

The two summands are closed subspaces covering the whole space. Countable intersections commute with restriction, so the P-space property passes to subspaces. Conversely, a countable intersection of open sets has open trace in each summand. Its complement is therefore the union of two closed sets, so the intersection is open. $\blacksquare$
