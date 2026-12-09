---
name: Topological groups with at most one point have the homeomorphism fixed-point
  property
kind: implication
hypotheses:
- subsingleton
- admits-topological-group-structure
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.HomeoGroups.subsingleton_admitsGroup_hfpp
---
## Statement

Every space that [has at most one point](../properties/subsingleton.md) and [admits a topological group structure](../properties/admits-topological-group-structure.md) has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Since a topological group is nonempty, the space is a singleton, and every self-map fixes its unique point. $\blacksquare$
