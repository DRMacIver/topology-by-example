---
name: Alexandrov spaces and closed-point wedges
kind: transfer
operator: wedge
lean_universe: shared
clauses:
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~arg1.alexandrov
  - ~arg2.alexandrov
  - result.alexandrov
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~result.alexandrov
  - arg1.alexandrov
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~result.alexandrov
  - arg2.alexandrov
status: lean
lean: TopologyByExample.Factors.ClosedCover.alexandrov_iff
lean_proof: ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).alexandrov_iff.mpr ⟨hx,hy⟩,
  fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).alexandrov_iff.mp h).1, fun _ _ h
  ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).alexandrov_iff.mp h).2⟩
---
## Statement

Suppose $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md). The [closed-point wedge](../operators/wedge.md) $X\vee Y$ is [Alexandrov](../properties/alexandrov.md) if and only if both $X$ and $Y$ are Alexandrov.

## Proof

The two summands are closed subspaces covering the whole space. Arbitrary intersections commute with restriction, so the Alexandrov property passes to subspaces. Conversely an intersection of open sets has open trace in each summand. The complement is then the union of two closed subsets and hence closed. $\blacksquare$
