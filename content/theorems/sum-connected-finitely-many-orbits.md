---
name: Finitely many orbits descend from a sum with a connected summand
kind: transfer
operator: sum
clauses:
  - [~arg1.connected, ~result.finitely-many-orbits, arg1.finitely-many-orbits]
  - [~arg1.connected, ~result.finitely-many-orbits, arg2.finitely-many-orbits]
  - [~arg2.connected, ~result.finitely-many-orbits, arg1.finitely-many-orbits]
  - [~arg2.connected, ~result.finitely-many-orbits, arg2.finitely-many-orbits]
status: lean
lean: TopologyByExample.IndependentProjection.finitelyManyOrbits_sum_iff_of_connected
lean_proof: >-
  ⟨fun hc ho ↦ ((TopologyByExample.IndependentProjection.finitelyManyOrbits_sum_iff_of_connected
    (X := X) (Y := Y) (Or.inl hc)).mp ho).1,
   fun hc ho ↦ ((TopologyByExample.IndependentProjection.finitelyManyOrbits_sum_iff_of_connected
    (X := X) (Y := Y) (Or.inl hc)).mp ho).2,
   fun hc ho ↦ ((TopologyByExample.IndependentProjection.finitelyManyOrbits_sum_iff_of_connected
    (X := X) (Y := Y) (Or.inr hc)).mp ho).1,
   fun hc ho ↦ ((TopologyByExample.IndependentProjection.finitelyManyOrbits_sum_iff_of_connected
    (X := X) (Y := Y) (Or.inr hc)).mp ho).2⟩
---
## Statement

If the [sum](../operators/sum.md) $X\sqcup Y$ has
[finitely many homeomorphism orbits](../properties/finitely-many-orbits.md)
and at least one summand is [connected](../properties/connected.md),
then each summand has finitely many homeomorphism orbits.

## Proof

Assume that $X$ is connected. For any two points of the same summand
that lie in the same orbit of the sum, choose a homeomorphism of the
sum taking one to the other. By [correcting the moves between summands](sum-connected-correction.md)
we can do this while preserving both summands. Restriction shows that
the two points were already in the same orbit of their summand.

Conversely any homeomorphism of one summand extends by the identity on
the other. Thus the orbit set of each summand injects into the finite
orbit set of the sum. $\blacksquare$
