---
name: Invariant-summand sum is not homogeneous (sum-nd)
kind: transfer
operator: sum
conditions:
- arg1.nonempty
- arg2.nonempty
clauses:
- - ~arg2.discrete
  - ~result.homogeneous
  - arg1.has-isolated-point
status: lean
lean: TopologyByExample.HomeoGroups.sum_not_homogeneous_of_inv
lean_proof: fun hd hh ↦ Classical.byContradiction fun hno ↦ by let _ := hd; exact
  TopologyByExample.HomeoGroups.sum_not_homogeneous_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete
  (X := X) (Y := Y) hno) hh
---
## Statement

When $X$ is nonempty without isolated points and $Y$ is nonempty discrete, $X \sqcup Y$ is not [homogeneous](../properties/homogeneous.md).

## Proof

No autohomeomorphism maps a point of the left summand into the right summand. $\blacksquare$
