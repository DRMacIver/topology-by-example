---
name: Invariant-summand sum is not homogeneous (sum-ctd)
kind: transfer
operator: sum
conditions:
- arg1.nontrivial
- arg2.nonempty
clauses:
- - ~arg1.connected
  - ~arg2.totally-disconnected
  - ~result.homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.sum_not_homogeneous_of_inv
lean_proof: 'fun hc htd ↦ by let _ := hc; let _ := htd; have _ : Nonempty X := inferInstance;
  exact TopologyByExample.HomeoGroups.sum_not_homogeneous_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected
  (X := X) (Y := Y))'
---
## Statement

When $X$ is connected with at least two points and $Y$ is nonempty and totally disconnected, $X \sqcup Y$ is not [homogeneous](../properties/homogeneous.md).

## Proof

No autohomeomorphism maps a point of the left summand into the right summand. $\blacksquare$
