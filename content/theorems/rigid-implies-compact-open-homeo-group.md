---
name: Rigid spaces have a compact-open topological homeomorphism group
kind: implication
hypotheses:
- rigid
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.HomeoGroups.rigid_compactOpenHomeoGroup
---
## Statement

Every [rigid](../properties/rigid.md) space has a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

The homeomorphism group is a singleton, on which composition and inversion are constant maps and hence continuous. $\blacksquare$
