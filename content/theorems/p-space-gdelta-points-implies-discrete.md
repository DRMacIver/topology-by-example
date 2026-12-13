---
name: "P-spaces with $G_\\delta$ points are discrete"
kind: implication
hypotheses: [p-space, gdelta-points]
conclusion: discrete
status: lean
lean: TopologyByExample.discreteTopology_of_pSpace_of_gdeltaPoints
cross_ids:
  pi-base: [T000510]
---
## Statement

Every [P-space](../properties/p-space.md) with [$G_\delta$ points](../properties/gdelta-points.md) is [discrete](../properties/discrete.md).

## Proof

Each singleton is a countable intersection of open sets and hence open by the P-space property. $\blacksquare$
