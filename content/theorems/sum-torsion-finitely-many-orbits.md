---
name: A torsion sum with finitely many orbits has summands with finitely many orbits
kind: transfer
operator: sum
clauses:
  - [~result.torsion-homeomorphism-group, ~result.finitely-many-orbits, arg1.finitely-many-orbits]
  - [~result.torsion-homeomorphism-group, ~result.finitely-many-orbits, arg2.finitely-many-orbits]
status: lean
lean: TopologyByExample.IndependentProjection.finitelyManyOrbits_sum_of_torsion
lean_proof: ⟨fun ht ho ↦ (@TopologyByExample.IndependentProjection.finitelyManyOrbits_sum_of_torsion X Y _ _ ht ho).1, fun ht ho ↦ (@TopologyByExample.IndependentProjection.finitelyManyOrbits_sum_of_torsion X Y _ _ ht ho).2⟩
---
## Statement

If the [sum](../operators/sum.md) $X\sqcup Y$ has a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md), then
both $X$ and $Y$ have finitely many orbits.

## Proof

Every homeomorphism of the sum has a positive power equal to the identity.
It follows by [localisation](clopen-return-orbit.md) that two points of one
summand lying in the same orbit of the sum can be matched by a homeomorphism
preserving that summand. Restriction yields a homeomorphism of the summand,
so the number of orbits there cannot exceed that in the sum. $\blacksquare$
