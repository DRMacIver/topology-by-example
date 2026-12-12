---
value: false
status: lean
lean: TopologyByExample.HomeoGroups.naturalsContinuumPower_not_compactOpenHomeoGroup
---
Take $A = \{1/(n+1) : n \in \mathbb{N}\} \subseteq I$. Restricting a function
to $A$ and its complement identifies $\mathbb{N}^I$ with
$\mathbb{N}^{\mathbb{N}} \times \mathbb{N}^{I \setminus A}$ by a homeomorphism.
Both factors are Hausdorff and the second contains the zero function.
By the [first factor theorem](../../theorems/product-compact-open-homeo-group-first-factor.md),
a compact-open topological homeomorphism group for $\mathbb{N}^I$ would give one for
Baire space $\mathbb{N}^{\mathbb{N}}$, where
[composition is discontinuous](../baire-space/compact-open-homeo-group.md).
$\blacksquare$
