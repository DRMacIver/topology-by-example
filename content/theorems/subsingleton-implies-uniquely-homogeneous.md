---
name: Spaces with at most one point are uniquely homogeneous
kind: implication
hypotheses:
- subsingleton
conclusion: uniquely-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.subsingleton_uniquelyHomogeneousSpace
---
## Statement

Every space that [has at most one point](../properties/subsingleton.md) is [uniquely homogeneous](../properties/uniquely-homogeneous.md).

## Proof

The identity is the unique autohomeomorphism and sends any point of the space to any other point. $\blacksquare$
