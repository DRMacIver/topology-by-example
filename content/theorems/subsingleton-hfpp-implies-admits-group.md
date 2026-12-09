---
name: Spaces with at most one point and the homeomorphism fixed-point property admit
  a topological group structure
kind: implication
hypotheses:
- subsingleton
- homeomorphism-fixed-point-property
conclusion: admits-topological-group-structure
status: lean
lean: TopologyByExample.HomeoGroups.subsingleton_hfpp_admitsGroup
---
## Statement

Every space that [has at most one point](../properties/subsingleton.md) and has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md) [admits a topological group structure](../properties/admits-topological-group-structure.md).

## Proof

The homeomorphism fixed-point property forces the space to be nonempty, so it is a singleton and carries the trivial topological group structure. $\blacksquare$
