---
name: Invariant-summand sum preserves compact-open topological homeomorphism group
  (sum-dn)
kind: transfer
operator: sum
conditions:
- arg1.nonempty
- arg2.nonempty
clauses:
- - ~arg1.discrete
  - ~arg1.compact-open-homeo-group
  - ~arg2.compact-open-homeo-group
  - arg2.has-isolated-point
  - result.compact-open-homeo-group
status: lean
lean: TopologyByExample.HomeoGroups.sum_compactOpenHomeoGroup_of_inv
lean_proof: fun hd h1 h2 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint
  Y)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_compactOpenHomeoGroup_of_inv
  (TopologyByExample.HomeoGroups.sum_preserves_inl_of_discrete_noIso (X := X) (Y :=
  Y) hno))
---
## Statement

When $X$ is nonempty discrete and $Y$ is nonempty without isolated points, $X \sqcup Y$ preserves [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md) from $(X, Y)$.

## Proof

Every autohomeomorphism of $X \sqcup Y$ preserves both summands, giving a topological group isomorphism $\operatorname{Homeo}(X \sqcup Y) \cong \operatorname{Homeo}(X) \times \operatorname{Homeo}(Y)$. $\blacksquare$
