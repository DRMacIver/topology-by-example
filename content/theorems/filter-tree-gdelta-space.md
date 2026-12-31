---
name: 'A filter tree is a $G_\delta$ space exactly when some countable intersection of filter members is empty'
kind: general
concerns: {properties: [gdelta-space, every-subset-gdelta, sigma-closed-discrete]}
status: lean
lean: TopologyByExample.FilterTree.gdelta_space_iff
---
## Statement

Suppose $\mathcal F$ contains the complement of every singleton
of its alphabet. The [filter tree](filter-tree-monotonically-normal.md)
$T(\mathcal F)$ is a [$G_\delta$ space](../properties/gdelta-space.md)
if and only if some sequence of filter members has empty intersection.

## Proof

If such a sequence exists the tree is
[σ-closed-discrete](filter-tree-sigma-closed-discrete.md), so
[every subset is a $G_\delta$](sigma-closed-discrete-implies-every-subset-gdelta.md).
Conversely the root singleton is closed. In a $G_\delta$ space
write it as a countable intersection of open neighbourhoods. Choose a
basic star at the root in each of them. Their allowed sets have empty
intersection since no child belongs to all these stars. $\blacksquare$
