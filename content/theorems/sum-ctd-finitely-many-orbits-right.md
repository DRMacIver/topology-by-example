---
name: Invariant-summand sum reflects finitely many orbits to right summand (sum-ctd)
kind: transfer
operator: sum
conditions:
- arg1.nontrivial
- arg2.nonempty
clauses:
- - ~arg1.connected
  - ~arg2.totally-disconnected
  - ~result.finitely-many-orbits
  - arg2.finitely-many-orbits
status: lean
lean: TopologyByExample.HomeoGroups.sum_finitelyManyOrbits_reflects_of_inv
lean_proof: fun hc htd h1 ↦ by let _ := hc; let _ := htd; let _ := h1; exact (TopologyByExample.HomeoGroups.sum_finitelyManyOrbits_reflects_of_inv
  (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected
  (X := X) (Y := Y))).2
---
## Statement

When $X$ is connected with at least two points and $Y$ is nonempty and totally disconnected, if $X \sqcup Y$ has [finitely many orbits](../properties/finitely-many-orbits.md), then its right summand does.

## Proof

Since every autohomeomorphism preserves both summands, the orbits of $X \sqcup Y$ are simply the orbits of $X$ together with those of $Y$. $\blacksquare$
