---
name: The hereditary Lindelöf property and closed-point wedges
kind: transfer
operator: wedge
lean_universe: shared
clauses:
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~arg1.hereditarily-lindelof
  - ~arg2.hereditarily-lindelof
  - result.hereditarily-lindelof
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~result.hereditarily-lindelof
  - arg1.hereditarily-lindelof
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~result.hereditarily-lindelof
  - arg2.hereditarily-lindelof
status: lean
lean: TopologyByExample.Factors.ClosedCover.hereditaryLindelof_iff
lean_proof: ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).hereditaryLindelof_iff.mpr
  ⟨hx,hy⟩, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).hereditaryLindelof_iff.mp h).1,
  fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).hereditaryLindelof_iff.mp h).2⟩
---
## Statement

Suppose $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md). The [closed-point wedge](../operators/wedge.md) $X\vee Y$ is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md) if and only if both $X$ and $Y$ are hereditarily Lindelöf.

## Proof

The two summands are closed subspaces covering the whole space. Hereditary Lindelöfness passes to subspaces. Conversely, given an open cover of any subspace, choose countably many members covering its intersection with each summand. Combining the two choices gives a countable subcover. $\blacksquare$
