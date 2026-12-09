---
name: Spaces with at most one point have a torsion homeomorphism group
kind: implication
hypotheses:
- subsingleton
conclusion: torsion-homeomorphism-group
status: lean
lean: TopologyByExample.HomeoGroups.subsingleton_torsionHomeomorphismGroup
---
## Statement

Every space that [has at most one point](../properties/subsingleton.md) has a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md).

## Proof

Every autohomeomorphism of a space with at most one point is the identity, which has order one. $\blacksquare$
