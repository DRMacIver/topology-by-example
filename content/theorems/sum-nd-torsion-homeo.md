---
name: Invariant-summand sum preserves torsion homeomorphism group (sum-nd)
kind: transfer
operator: sum
conditions:
- arg1.nonempty
- arg2.nonempty
clauses:
- - ~arg2.discrete
  - ~arg1.torsion-homeomorphism-group
  - ~arg2.torsion-homeomorphism-group
  - arg1.has-isolated-point
  - result.torsion-homeomorphism-group
status: lean
lean: TopologyByExample.HomeoGroups.sum_torsion_of_inv
lean_proof: fun hd h1 h2 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint
  X)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_torsion_of_inv
  (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete (X := X) (Y :=
  Y) hno))
---
## Statement

When $X$ is nonempty without isolated points and $Y$ is nonempty discrete, $X \sqcup Y$ preserves [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md) from $(X, Y)$.

## Proof

Every autohomeomorphism of $X \sqcup Y$ preserves both summands, giving a topological group isomorphism $\operatorname{Homeo}(X \sqcup Y) \cong \operatorname{Homeo}(X) \times \operatorname{Homeo}(Y)$. $\blacksquare$
