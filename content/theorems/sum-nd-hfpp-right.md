---
name: Invariant-summand sum inherits HFPP from right summand (sum-nd)
kind: transfer
operator: sum
conditions:
- arg1.nonempty
- arg2.nonempty
clauses:
- - ~arg2.discrete
  - ~arg2.homeomorphism-fixed-point-property
  - arg1.has-isolated-point
  - result.homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.HomeoGroups.sum_hfpp_of_right_of_inv
lean_proof: fun hd h1 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint
  X)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; exact TopologyByExample.HomeoGroups.sum_hfpp_of_right_of_inv
  (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete (X := X) (Y :=
  Y) hno))
---
## Statement

When $X$ is nonempty without isolated points and $Y$ is nonempty discrete, $X \sqcup Y$ has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md) whenever its right summand does.

## Proof

Every autohomeomorphism restricts to an autohomeomorphism of the right summand, which has a fixed point. $\blacksquare$
