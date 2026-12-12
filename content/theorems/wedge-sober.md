---
name: A closed-point wedge is sober iff both summands are
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.sober, ~arg2.sober, result.sober]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.sober, arg1.sober]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.sober, arg2.sober]
status: lean
lean: TopologyByExample.ClosedPointWedge.soberSpace_iff
lean_proof: >-
  ⟨fun hX hY hx hy ↦ by let := hX; let := hY; exact TopologyByExample.ClosedPointWedge.soberSpace_iff.mpr ⟨hx, hy⟩,
  fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.soberSpace_iff.mp h).1,
  fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.soberSpace_iff.mp h).2⟩
---
## Statement

Suppose $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md).
Their [closed-point wedge](../operators/wedge.md) $X\vee Y$ is
[sober](../properties/sober.md) if and only if both summands are.

## Proof

The two summands are closed subspaces. Sobriety passes to closed
subspaces, since their irreducible closed subsets are also irreducible
and closed in the ambient space and contain their generic points.

Conversely, if both summands are sober then the wedge is [T₀](wedge-t0.md).
Let $F$ be an irreducible closed subset of the wedge. Its intersections
with the two closed summands are closed and cover $F$, so one equals
$F$. In that summand $F$ has a generic point. The closure of this point
is unchanged in the wedge because the summand is closed. $\blacksquare$
