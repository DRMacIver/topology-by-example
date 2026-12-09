---
name: Discrete spaces have a compact-open topological homeomorphism group
kind: implication
hypotheses:
- discrete
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.HomeoGroups.discrete_compactOpenHomeoGroup
---
## Statement

Every [discrete](../properties/discrete.md) space has a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

Compact subsets of a discrete space are finite and every singleton is open, so the compact-open topology on $\operatorname{Homeo}(X)$ coincides with the topology of pointwise convergence on permutations, under which composition and inversion are continuous. $\blacksquare$
