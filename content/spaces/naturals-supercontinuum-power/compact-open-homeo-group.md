---
value: false
status: lean
lean: TopologyByExample.HomeoGroups.naturalsSupercontinuumPower_not_compactOpenHomeoGroup
---
Let $A = \{\{1/(n+1)\} : n \in \mathbb{N}\} \subseteq J$. Grouping these singleton
coordinates together identifies $\mathbb{N}^J$ with
$\mathbb{N}^{\mathbb{N}} \times \mathbb{N}^{J \setminus A}$ by a homeomorphism.
Both factors are Hausdorff and the second contains the zero function.
By the [first factor theorem](../../theorems/product-compact-open-homeo-group-first-factor.md),
a compact-open topological homeomorphism group for $\mathbb{N}^J$ would give one for
Baire space $\mathbb{N}^{\mathbb{N}}$, where
[composition is discontinuous](../baire-space/compact-open-homeo-group.md).
$\blacksquare$
