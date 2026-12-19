---
name: Bihomogeneity from separability and local motions
kind: implication
hypotheses: [t1, separable, homogeneous, strongly-locally-homogeneous]
conclusion: bihomogeneous
status: lean
lean: TopologyByExample.HomeoGroups.bihomogeneous_of_separable_homogeneous_slh
---
## Statement

Every [homogeneous](../properties/homogeneous.md)
[separable](../properties/separable.md)
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
[$T_1$](../properties/t1.md) space is [bihomogeneous](../properties/bihomogeneous.md).

## Proof

The [clopen exchange argument](metrizable-homogeneous-slh-implies-bihomogeneous.md)
interchanges any two points in different components and does not require
a metric. If some component contains distinct points,
[every component is open](homogeneous-slh-nontrivial-component-implies-open-components.md).
Each meets a fixed countable dense set in a dense set and inherits
[strong local homogeneity](open-subspace-strongly-locally-homogeneous.md).
Thus each component is [strongly 2-homogeneous](connected-separable-t1-slh-implies-strongly-2-homogeneous.md),
and interchanges within it extend by the identity. $\blacksquare$
