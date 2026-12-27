---
name: 'Finitely many points below a point'
kind: general
concerns:
  properties: [point-finite-base, t0, alexandrov]
status: lean
lean: TopologyByExample.HasPointFiniteBase.finite_closure
---
## Statement

In a [$T_0$ space](../properties/t0.md) with a
[point-finite base](../properties/point-finite-base.md), every
singleton has finite closure.

For Alexandrov spaces there is a
[converse](alexandrov-finite-closures-point-finite-base.md).

## Proof

A basic open set meeting $\overline{\{x\}}$ contains $x$.
Only finitely many members of the base can therefore meet the
closure. Distinct points of the closure have different membership
patterns in that finite family, by $T_0$. There are only finitely many
such patterns. $\blacksquare$
