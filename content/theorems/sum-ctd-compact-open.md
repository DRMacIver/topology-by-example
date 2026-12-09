---
name: Invariant-summand sum preserves compact-open topological homeomorphism group
  (sum-ctd)
kind: transfer
operator: sum
conditions:
- arg1.nontrivial
- arg2.nonempty
clauses:
- - ~arg1.connected
  - ~arg2.totally-disconnected
  - ~arg1.compact-open-homeo-group
  - ~arg2.compact-open-homeo-group
  - result.compact-open-homeo-group
status: lean
lean: TopologyByExample.HomeoGroups.sum_compactOpenHomeoGroup_of_inv
lean_proof: fun hc htd h1 h2 ↦ by let _ := hc; let _ := htd; let _ := h1; let _ :=
  h2; exact TopologyByExample.HomeoGroups.sum_compactOpenHomeoGroup_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected
  (X := X) (Y := Y))
---
## Statement

When $X$ is connected with at least two points and $Y$ is nonempty and totally disconnected, $X \sqcup Y$ preserves [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md) from $(X, Y)$.

## Proof

Every autohomeomorphism of $X \sqcup Y$ preserves both summands, giving a topological group isomorphism $\operatorname{Homeo}(X \sqcup Y) \cong \operatorname{Homeo}(X) \times \operatorname{Homeo}(Y)$. $\blacksquare$
