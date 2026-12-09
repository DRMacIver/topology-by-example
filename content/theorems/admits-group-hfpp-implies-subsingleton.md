---
name: Topological groups with the homeomorphism fixed-point property have at most
  one point
kind: implication
hypotheses:
- admits-topological-group-structure
- homeomorphism-fixed-point-property
conclusion: subsingleton
status: lean
lean: TopologyByExample.HomeoGroups.admitsGroup_hfpp_subsingleton
---
## Statement

Every space that [admits a topological group structure](../properties/admits-topological-group-structure.md) and has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md) [has at most one point](../properties/subsingleton.md).

## Proof

If $a \ne b$, left translation by $a b^{-1} \ne 1$ is a fixed-point-free autohomeomorphism. $\blacksquare$
