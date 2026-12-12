---
name: The KC property and closed-point wedges
kind: transfer
operator: wedge
lean_universe: shared
clauses:
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~arg1.kc-space
  - ~arg2.kc-space
  - result.kc-space
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~result.kc-space
  - arg1.kc-space
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~result.kc-space
  - arg2.kc-space
status: lean
lean: TopologyByExample.Factors.ClosedCover.kc_iff
lean_proof: ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).kc_iff.mpr ⟨hx,hy⟩, fun
  _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).kc_iff.mp h).1, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge
  (X := X) (Y := Y)).kc_iff.mp h).2⟩
---
## Statement

Suppose $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md). The [closed-point wedge](../operators/wedge.md) $X\vee Y$ is [KC](../properties/kc-space.md) if and only if both $X$ and $Y$ are KC.

## Proof

The two summands are closed subspaces covering the whole space. The KC property passes to subspaces since compact sets remain compact under inclusion and closedness restricts. Conversely a compact subset meets each closed summand in a compact subset, which is closed there by the KC property. It is therefore the union of two closed sets. $\blacksquare$
