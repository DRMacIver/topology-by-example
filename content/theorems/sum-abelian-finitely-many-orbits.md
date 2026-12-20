---
name: An abelian sum with finitely many orbits has summands with finitely many orbits
kind: transfer
operator: sum
clauses:
  - [~result.abelian-homeomorphism-group, ~result.finitely-many-orbits, arg1.finitely-many-orbits]
  - [~result.abelian-homeomorphism-group, ~result.finitely-many-orbits, arg2.finitely-many-orbits]
status: lean
lean: TopologyByExample.IndependentProjection.finitelyManyOrbits_sum_of_abelian
lean_proof: ⟨fun ha ho ↦ (@TopologyByExample.IndependentProjection.finitelyManyOrbits_sum_of_abelian X Y _ _ ha ho).1, fun ha ho ↦ (@TopologyByExample.IndependentProjection.finitelyManyOrbits_sum_of_abelian X Y _ _ ha ho).2⟩
---
## Statement

If the [sum](../operators/sum.md) $X\sqcup Y$ has an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md), then
both $X$ and $Y$ have finitely many orbits.

## Proof

The square of every homeomorphism preserves each summand by the
[clopen subspace argument](sum-clopen-match-abelian.md).
Whenever it is possible to carry one point of $X$ to another in the sum,
one can therefore [do so while fixing $Y$](clopen-return-orbit.md).
Thus each orbit of the sum meets at most one orbit of $X$, and similarly
for $Y$. $\blacksquare$
