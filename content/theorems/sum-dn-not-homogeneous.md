---
name: Invariant-summand sum is not homogeneous (sum-dn)
kind: transfer
operator: sum
conditions:
- arg1.nonempty
- arg2.nonempty
clauses:
- - ~arg1.discrete
  - ~result.homogeneous
  - arg2.has-isolated-point
status: lean
lean: TopologyByExample.HomeoGroups.sum_not_homogeneous_of_inv
lean_proof: fun hd hh ↦ Classical.byContradiction fun hno ↦ by let _ := hd; exact
  TopologyByExample.HomeoGroups.sum_not_homogeneous_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_discrete_noIso
  (X := X) (Y := Y) hno) hh
---
## Statement

When $X$ is nonempty discrete and $Y$ is nonempty without isolated points, $X \sqcup Y$ is not [homogeneous](../properties/homogeneous.md).

## Proof

No autohomeomorphism maps a point of the left summand into the right summand. $\blacksquare$
