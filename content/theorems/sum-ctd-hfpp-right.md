---
name: Invariant-summand sum inherits HFPP from right summand (sum-ctd)
kind: transfer
operator: sum
conditions:
- arg1.nontrivial
- arg2.nonempty
clauses:
- - ~arg1.connected
  - ~arg2.totally-disconnected
  - ~arg2.homeomorphism-fixed-point-property
  - result.homeomorphism-fixed-point-property
exchange: true
status: lean
lean: TopologyByExample.HomeoGroups.sum_hfpp_of_right_of_inv
lean_proof: fun hc htd h1 ↦ by let _ := hc; let _ := htd; let _ := h1; exact TopologyByExample.HomeoGroups.sum_hfpp_of_right_of_inv
  (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected
  (X := X) (Y := Y))
---
## Statement

When $X$ is connected with at least two points and $Y$ is nonempty and totally disconnected, $X \sqcup Y$ has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md) whenever $Y$ does.

The same holds with the two summands exchanged.

## Proof

Every autohomeomorphism restricts to an autohomeomorphism of the right summand, which has a fixed point.

Exchanging the two summands changes the sum only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
