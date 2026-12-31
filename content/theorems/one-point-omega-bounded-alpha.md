---
name: 'The five $\alpha$-properties pass to the one-point compactification of an $\omega$-bounded space'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.omega-bounded, ~arg1.alpha-1, result.alpha-1]
  - [~arg1.omega-bounded, ~arg1.alpha-1-5, result.alpha-1-5]
  - [~arg1.omega-bounded, ~arg1.alpha-2, result.alpha-2]
  - [~arg1.omega-bounded, ~arg1.alpha-3, result.alpha-3]
  - [~arg1.omega-bounded, ~arg1.alpha-4, result.alpha-4]
status: lean
lean: TopologyByExample.Alpha.onePoint_omega
lean_proof: >-
  ⟨fun h ↦ @TopologyByExample.Alpha.onePoint_omega X t .one h,
  fun h ↦ @TopologyByExample.Alpha.onePoint_omega X t .half h,
  fun h ↦ @TopologyByExample.Alpha.onePoint_omega X t .two h,
  fun h ↦ @TopologyByExample.Alpha.onePoint_omega X t .three h,
  fun h ↦ @TopologyByExample.Alpha.onePoint_omega X t .four h⟩
---
## Statement

If $X$ is [$\omega$-bounded](../properties/omega-bounded.md), each of
[$\alpha_1$](../properties/alpha-1.md), [$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md), [$\alpha_3$](../properties/alpha-3.md)
and [$\alpha_4$](../properties/alpha-4.md) passes from $X$ to its
[one-point compactification](../operators/one-point-compactification.md).

## Proof

At each ordinary point delete $\infty$ from every row and apply
the given property in the open copy of $X$. At $\infty$ there are no
converging rows. Indeed the ordinary part of any countably infinite
row is contained in its compact closure in $X$, whose complement
is a neighbourhood of $\infty$ missing infinitely many points of
the row. $\blacksquare$
