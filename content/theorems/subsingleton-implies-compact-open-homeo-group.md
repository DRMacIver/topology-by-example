---
name: Spaces with at most one point have a compact-open topological homeomorphism
  group
kind: implication
hypotheses:
- subsingleton
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.HomeoGroups.subsingleton_compactOpenHomeoGroup
---
## Statement

Every space that [has at most one point](../properties/subsingleton.md) has a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

The homeomorphism group has only one element, so composition and inversion are constant maps and hence continuous. $\blacksquare$
