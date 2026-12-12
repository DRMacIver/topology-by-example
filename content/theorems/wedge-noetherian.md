---
name: Noetherian spaces and closed-point wedges
kind: transfer
operator: wedge
lean_universe: shared
clauses:
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~arg1.noetherian
  - ~arg2.noetherian
  - result.noetherian
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~result.noetherian
  - arg1.noetherian
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~result.noetherian
  - arg2.noetherian
status: lean
lean: TopologyByExample.Factors.ClosedCover.noetherian_iff
lean_proof: ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).noetherian_iff.mpr ⟨hx,hy⟩,
  fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).noetherian_iff.mp h).1, fun _ _ h
  ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).noetherian_iff.mp h).2⟩
---
## Statement

Suppose $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md). The [closed-point wedge](../operators/wedge.md) $X\vee Y$ is [Noetherian](../properties/noetherian.md) if and only if both $X$ and $Y$ are Noetherian.

## Proof

The two summands are closed subspaces covering the whole space. A space is Noetherian exactly when every subset is compact. This property passes to subspaces. Conversely every subset is the union of its intersections with the summands, so is compact when both intersections are compact. $\blacksquare$
