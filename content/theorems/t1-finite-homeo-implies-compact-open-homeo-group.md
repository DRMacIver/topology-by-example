---
name: T1 spaces with a finite homeomorphism group have a compact-open topological
  homeomorphism group
kind: implication
hypotheses:
- t1
- finite-homeomorphism-group
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.HomeoGroups.t1_finiteHomeo_compactOpenHomeoGroup
---
## Statement

Every [$T_1$](../properties/t1.md) space with a [finite homeomorphism group](../properties/finite-homeomorphism-group.md) has a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

In a $T_1$ space the compact-open topology on $\operatorname{Homeo}(X)$ is $T_1$ (distinct homeomorphisms disagree at a point $x$, whose singleton is compact while the complement of a singleton is open). A finite $T_1$ space is discrete, so composition and inversion are automatically continuous. $\blacksquare$
