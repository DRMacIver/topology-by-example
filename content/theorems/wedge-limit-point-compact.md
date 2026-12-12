---
name: Limit point compactness and closed-point wedges
kind: transfer
operator: wedge
lean_universe: shared
clauses:
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~arg1.limit-point-compact
  - ~arg2.limit-point-compact
  - result.limit-point-compact
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~result.limit-point-compact
  - arg1.limit-point-compact
- - ~arg1.has-closed-point
  - ~arg2.has-closed-point
  - ~result.limit-point-compact
  - arg2.limit-point-compact
status: lean
lean: TopologyByExample.Factors.ClosedCover.limitPoint_iff
lean_proof: ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).limitPoint_iff.mpr ⟨hx,hy⟩,
  fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).limitPoint_iff.mp h).1, fun _ _ h
  ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).limitPoint_iff.mp h).2⟩
---
## Statement

Suppose $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md). The [closed-point wedge](../operators/wedge.md) $X\vee Y$ is [limit point compact](../properties/limit-point-compact.md) if and only if both $X$ and $Y$ are limit point compact.

## Proof

The two summands are closed subspaces covering the whole space. If an infinite subset of one summand has an accumulation point in the wedge, that point lies in the same summand by closedness and is still an accumulation point there. Conversely an infinite subset of the wedge meets some summand in an infinite set. Any accumulation point of that intersection in the summand remains an accumulation point in the wedge. $\blacksquare$
