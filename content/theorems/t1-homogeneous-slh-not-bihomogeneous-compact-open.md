---
name: Compact-open continuity when local motions do not give all interchanges
kind: implication
hypotheses: [t1, homogeneous, strongly-locally-homogeneous, ~bihomogeneous]
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.HomeoGroups.compactOpen_of_homogeneous_slh_not_bihomogeneous
---
## Statement

Suppose a [homogeneous](../properties/homogeneous.md),
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
[$T_1$](../properties/t1.md) space $X$ fails
[bihomogeneity](../properties/bihomogeneous.md). Then
[composition and inversion are continuous in the compact-open topology](../properties/compact-open-homeo-group.md).

## Proof

The space is [Hausdorff](homogeneous-slh-non-hausdorff-bihomogeneous.md).
Points in different components can be interchanged by a clopen exchange,
as in the [metrizable case](metrizable-homogeneous-slh-implies-bihomogeneous.md).
Thus some component is nontrivial and
[the components are open](homogeneous-slh-nontrivial-component-implies-open-components.md).
They inherit [strong local homogeneity](open-subspace-strongly-locally-homogeneous.md).

By [the component criterion](homogeneous-open-bihomogeneous-components.md)
some component fails bihomogeneity. This component must be a
[cut-point space](connected-t1-slh-not-cut-point-space-implies-strongly-2-homogeneous.md).
It is therefore [linearly orderable](t1-slh-cut-point-space-implies-linearly-orderable.md)
and [locally compact](connected-linearly-orderable-implies-locally-compact.md).
Homogeneity makes all components homeomorphic, so $X$ is locally compact.
It is also [locally connected](regular-strongly-locally-homogeneous-open-components-implies-locally-connected.md).
The [compact-open continuity theorem](locally-compact-locally-connected-t2-implies-compact-open-homeo-group.md)
now applies. $\blacksquare$
