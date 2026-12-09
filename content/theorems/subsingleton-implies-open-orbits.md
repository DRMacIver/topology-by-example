---
name: Spaces with at most one point have open homeomorphism orbits
kind: implication
hypotheses:
- subsingleton
conclusion: open-orbits
status: lean
lean: TopologyByExample.HomeoGroups.subsingleton_openOrbitsSpace
---
## Statement

Every space that [has at most one point](../properties/subsingleton.md) has [open homeomorphism orbits](../properties/open-orbits.md).

## Proof

Every orbit of a space with at most one point is the whole space, which is open. $\blacksquare$
