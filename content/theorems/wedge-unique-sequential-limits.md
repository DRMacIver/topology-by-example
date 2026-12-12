---
name: Unique sequential limits in closed-point wedges
kind: transfer
operator: wedge
lean_universe: shared
clauses:
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~arg1.unique-sequential-limits
  - ~arg2.unique-sequential-limits
  - result.unique-sequential-limits
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~result.unique-sequential-limits
  - arg1.unique-sequential-limits
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~result.unique-sequential-limits
  - arg2.unique-sequential-limits
status: lean
lean: TopologyByExample.Factors.ClosedCover.unique_iff
lean_proof: ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).unique_iff.mpr ⟨hx,hy⟩,
  fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).unique_iff.mp h).1, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge
  (X := X) (Y := Y)).unique_iff.mp h).2⟩
---
## Statement

Suppose $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md). The [closed-point wedge](../operators/wedge.md) $X\vee Y$ has [unique sequential limits](../properties/unique-sequential-limits.md) if and only if both $X$ and $Y$ have unique sequential limits.

## Proof

The two summands are closed subspaces covering the whole space. Uniqueness of sequential limits passes to every subspace. Conversely a sequence with two limits has a subsequence in one summand, since there are only two summands. Both limits of the subsequence lie in that summand by closedness. They coincide by uniqueness there. $\blacksquare$
