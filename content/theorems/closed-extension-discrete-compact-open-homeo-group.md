---
name: Closed extensions of discrete spaces have a compact-open topological homeomorphism
  group
kind: transfer
operator: closed-extension
clauses:
- - ~arg1.discrete
  - result.compact-open-homeo-group
status: lean
lean: TopologyByExample.HomeoGroups.closedExtension_compactOpenHomeoGroup_of_discrete
lean_proof: fun h ↦ let _ := h; TopologyByExample.HomeoGroups.closedExtension_compactOpenHomeoGroup_of_discrete
---
## Statement

If $X$ is [discrete](../properties/discrete.md), then $X^+$ has a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

Compact subsets of $X^+$ are finite and every pair $\{p, y\}$ is open, so the compact-open topology on $\operatorname{Homeo}(X^+)$ coincides with the topology of pointwise convergence on $\operatorname{Homeo}(X)$. $\blacksquare$
