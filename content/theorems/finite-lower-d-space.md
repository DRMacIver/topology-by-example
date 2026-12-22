---
name: When a finite lower Vietoris hyperspace is a d-space
kind: transfer
operator: finite-lower
clauses:
  - [~arg1.t1, ~arg1.finite, result.d-space]
  - [~result.d-space, arg1.t1]
  - [~result.d-space, arg1.finite]
status: lean
lean: TopologyByExample.FiniteLower.dSpace_iff
lean_proof: >-
  ⟨fun h k ↦ TopologyByExample.FiniteLower.dSpace_iff.mpr ⟨h,k⟩,
  fun h ↦ (TopologyByExample.FiniteLower.dSpace_iff.mp h).1,
  fun h ↦ (TopologyByExample.FiniteLower.dSpace_iff.mp h).2⟩
---
## Statement

The [finite lower Vietoris hyperspace](../operators/finite-lower.md)
of $X$ is a [$d$-space](../properties/d-space.md) if and only if $X$
is finite and $T_1$.

## Proof

*If $X$ is finite and $T_1$*, the hyperspace is
[$T_0$](finite-lower-t0.md). Every directed family has a
[greatest member](finite-lower-bounded-directed.md) since $X$ itself
is a finite bound. This member is a supremum in the closure.

*If the hyperspace is a $d$-space*, it is $T_0$, so
[$X$ is $T_1$ and the order is inclusion](finite-lower-t-d.md).
If $X$ were infinite, all its nonempty finite sets would form a
directed family under union with no finite upper bound. $\blacksquare$
