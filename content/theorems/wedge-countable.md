---
name: Countability and closed-point wedges
kind: transfer
operator: wedge
lean_universe: shared
clauses:
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~arg1.countable
  - ~arg2.countable
  - result.countable
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~result.countable
  - arg1.countable
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~result.countable
  - arg2.countable
status: lean
lean: TopologyByExample.Factors.ClosedCover.countable_iff
lean_proof: ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).countable_iff.mpr ⟨hx,hy⟩,
  fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).countable_iff.mp h).1, fun _ _ h ↦
  ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).countable_iff.mp h).2⟩
---
## Statement

Suppose $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md). The [closed-point wedge](../operators/wedge.md) $X\vee Y$ is [countable](../properties/countable.md) if and only if both $X$ and $Y$ are countable.

## Proof

The two summands are closed subspaces covering the whole space. Every subset of a countable space is countable. Conversely a union of two countable sets is countable. $\blacksquare$
