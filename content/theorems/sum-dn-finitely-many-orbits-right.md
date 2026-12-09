---
name: Invariant-summand sum reflects finitely many orbits to right summand (sum-dn)
kind: transfer
operator: sum
conditions:
- arg1.nonempty
- arg2.nonempty
clauses:
- - ~arg1.discrete
  - ~result.finitely-many-orbits
  - arg2.has-isolated-point
  - arg2.finitely-many-orbits
status: lean
lean: TopologyByExample.HomeoGroups.sum_finitelyManyOrbits_reflects_of_inv
lean_proof: fun hd h1 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint
  Y)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; exact (TopologyByExample.HomeoGroups.sum_finitelyManyOrbits_reflects_of_inv
  (TopologyByExample.HomeoGroups.sum_preserves_inl_of_discrete_noIso (X := X) (Y :=
  Y) hno)).2)
---
## Statement

When $X$ is nonempty discrete and $Y$ is nonempty without isolated points, if $X \sqcup Y$ has [finitely many orbits](../properties/finitely-many-orbits.md), then its right summand does.

## Proof

Since every autohomeomorphism preserves both summands, the orbits of $X \sqcup Y$ are simply the orbits of $X$ together with those of $Y$. $\blacksquare$
