---
name: Invariant-summand sum reflects finitely many orbits to right summand (sum-nd)
kind: transfer
operator: sum
conditions:
- arg1.nonempty
- arg2.nonempty
clauses:
- - ~arg2.discrete
  - ~result.finitely-many-orbits
  - arg1.has-isolated-point
  - arg2.finitely-many-orbits
status: lean
lean: TopologyByExample.HomeoGroups.sum_finitelyManyOrbits_reflects_of_inv
lean_proof: fun hd h1 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint
  X)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; exact (TopologyByExample.HomeoGroups.sum_finitelyManyOrbits_reflects_of_inv
  (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete (X := X) (Y :=
  Y) hno)).2)
---
## Statement

When $X$ is nonempty without isolated points and $Y$ is nonempty discrete, if $X \sqcup Y$ has [finitely many orbits](../properties/finitely-many-orbits.md), then its right summand does.

## Proof

Since every autohomeomorphism preserves both summands, the orbits of $X \sqcup Y$ are simply the orbits of $X$ together with those of $Y$. $\blacksquare$
