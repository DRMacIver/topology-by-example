---
name: Spaces with at most one point have a finite homeomorphism group
kind: implication
hypotheses:
- subsingleton
conclusion: finite-homeomorphism-group
status: lean
lean: TopologyByExample.HomeoGroups.subsingleton_finiteHomeomorphismGroup
---
## Statement

Every space that [has at most one point](../properties/subsingleton.md) has a [finite homeomorphism group](../properties/finite-homeomorphism-group.md).

## Proof

A space with at most one point has only the identity autohomeomorphism, so its homeomorphism group has size one. $\blacksquare$
