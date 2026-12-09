---
name: Spaces with at most one point have an abelian homeomorphism group
kind: implication
hypotheses:
- subsingleton
conclusion: abelian-homeomorphism-group
status: lean
lean: TopologyByExample.HomeoGroups.subsingleton_abelianHomeomorphismGroup
---
## Statement

Every space that [has at most one point](../properties/subsingleton.md) has an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).

## Proof

Any two autohomeomorphisms of a space with at most one point coincide with the identity and therefore commute. $\blacksquare$
