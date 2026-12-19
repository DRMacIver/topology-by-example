---
name: Compatible groups on homogeneous locally connected Polish spaces with countable dispersion
kind: implication
hypotheses: [homogeneous, separable, completely-metrizable, locally-connected, has-countable-dispersion-set, ~empty-space-property]
conclusion: admits-topological-group-structure
status: lean
lean: TopologyByExample.PolishSpaces.homogeneous_dispersion_admitsTopologicalGroupStructure
---
## Statement

Every nonempty [homogeneous](../properties/homogeneous.md)
[locally connected](../properties/locally-connected.md)
[Polish space](../properties/polish.md) with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
[admits a topological group structure](../properties/admits-topological-group-structure.md).

## Proof

If a point is isolated, homogeneity makes every point isolated.
The [discrete case](discrete-nonempty-implies-admits-topological-group-structure.md)
follows. Otherwise countable dispersion gives
[local real coordinates](homogeneous-dispersion-one-manifold.md).
Since a Polish space is second countable and Hausdorff, the result
for [homogeneous one-manifolds](homogeneous-one-manifold-admits-group.md)
applies, even if the space is disconnected.
