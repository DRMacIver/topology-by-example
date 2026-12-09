---
name: Spaces with at most one point are strongly locally homogeneous
kind: implication
hypotheses:
- subsingleton
conclusion: strongly-locally-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.subsingleton_stronglyLocallyHomogeneousSpace
---
## Statement

Every space that [has at most one point](../properties/subsingleton.md) is [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).

## Proof

For any point and open neighbourhood, the neighbourhood itself works with the identity autohomeomorphism. $\blacksquare$
