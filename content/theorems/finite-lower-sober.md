---
name: When a finite lower Vietoris hyperspace is sober
kind: transfer
operator: finite-lower
clauses:
  - [~arg1.t1, ~arg1.finite, result.sober]
  - [~result.sober, arg1.t1]
  - [~result.sober, arg1.finite]
status: lean
lean: TopologyByExample.FiniteLower.soberSpace_iff
lean_proof: >-
  ⟨fun h k ↦ TopologyByExample.FiniteLower.soberSpace_iff.mpr ⟨h,k⟩,
  fun h ↦ (TopologyByExample.FiniteLower.soberSpace_iff.mp h).1,
  fun h ↦ (TopologyByExample.FiniteLower.soberSpace_iff.mp h).2⟩
---
## Statement

The [finite lower Vietoris hyperspace](../operators/finite-lower.md)
of $X$ is [sober](../properties/sober.md) if and only if $X$ is
finite and $T_1$.

## Proof

*If $X$ is finite and $T_1$*, the hyperspace is
[$T_0$](finite-lower-t0.md). Every nonempty closed set of $X$ is
the closure of itself, so the [finite generation criterion](finite-lower-quasi-sober-criterion.md)
gives quasi-sobriety of the hyperspace.

*If the hyperspace is sober*, its $T_0$ property forces
[$X$ to be $T_1$](finite-lower-t-d.md). If $X$ is nonempty, it is
the closure of a finite subset by the same criterion. Finite sets
are closed, so $X$ is finite. The empty case is immediate. $\blacksquare$
