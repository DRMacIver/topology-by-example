---
name: The $T_D$ property and closed-point wedges
kind: transfer
operator: wedge
lean_universe: shared
clauses:
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~arg1.t-d
  - ~arg2.t-d
  - result.t-d
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~result.t-d
  - arg1.t-d
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~result.t-d
  - arg2.t-d
status: lean
lean: TopologyByExample.Factors.ClosedCover.td_iff
lean_proof: ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).td_iff.mpr ⟨hx,hy⟩, fun
  _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).td_iff.mp h).1, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge
  (X := X) (Y := Y)).td_iff.mp h).2⟩
---
## Statement

Suppose $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md). The [closed-point wedge](../operators/wedge.md) $X\vee Y$ is [$T_D$](../properties/t-d.md) if and only if both $X$ and $Y$ are $T_D$.

## Proof

The two summands are closed subspaces covering the whole space. Local closedness of singletons passes to subspaces by restricting the open and closed sets whose intersection is the singleton. Conversely a singleton locally closed in a closed summand is locally closed in the whole space. Indeed its relatively closed part is closed in the whole space, and its relatively open part is the trace of an open set. $\blacksquare$
