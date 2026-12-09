---
name: Invariant-summand sum preserves finite homeomorphism group (sum-ctd)
kind: transfer
operator: sum
conditions:
- arg1.nontrivial
- arg2.nonempty
clauses:
- - ~arg1.connected
  - ~arg2.totally-disconnected
  - ~arg1.finite-homeomorphism-group
  - ~arg2.finite-homeomorphism-group
  - result.finite-homeomorphism-group
status: lean
lean: TopologyByExample.HomeoGroups.sum_finiteHomeo_of_inv
lean_proof: fun hc htd h1 h2 ↦ by let _ := hc; let _ := htd; let _ := h1; let _ :=
  h2; exact TopologyByExample.HomeoGroups.sum_finiteHomeo_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected
  (X := X) (Y := Y))
---
## Statement

When $X$ is connected with at least two points and $Y$ is nonempty and totally disconnected, $X \sqcup Y$ preserves [finite homeomorphism group](../properties/finite-homeomorphism-group.md) from $(X, Y)$.

## Proof

Every autohomeomorphism of $X \sqcup Y$ preserves both summands, giving a topological group isomorphism $\operatorname{Homeo}(X \sqcup Y) \cong \operatorname{Homeo}(X) \times \operatorname{Homeo}(Y)$. $\blacksquare$
