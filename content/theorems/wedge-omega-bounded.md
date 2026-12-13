---
name: ω-boundedness and closed-point wedges
kind: transfer
operator: wedge
lean_universe: shared
clauses:
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~arg1.omega-bounded
  - ~arg2.omega-bounded
  - result.omega-bounded
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~result.omega-bounded
  - arg1.omega-bounded
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~result.omega-bounded
  - arg2.omega-bounded
status: lean
lean: TopologyByExample.Factors.ClosedCover.omega_iff
lean_proof: ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).omega_iff.mpr ⟨hx,hy⟩,
  fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).omega_iff.mp h).1, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge
  (X := X) (Y := Y)).omega_iff.mp h).2⟩
---
## Statement

Suppose $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md). The [closed-point wedge](../operators/wedge.md) $X\vee Y$ is [ω-bounded](../properties/omega-bounded.md) if and only if both $X$ and $Y$ are ω-bounded.

## Proof

The two summands are closed subspaces covering the whole space. For a countable set in one summand its closure in that summand equals its ambient closure, by closedness. This proves reflection. Conversely split any countable set into its two traces. Its closure is the union of the closures of these traces, which are compact by assumption. $\blacksquare$
