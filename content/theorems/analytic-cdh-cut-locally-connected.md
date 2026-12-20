---
name: Local connectedness of regular analytic countable dense homogeneous spaces with a cut point
kind: general
concerns:
  properties: [countable-dense-homogeneous, has-cut-point, regular, polish, locally-connected]
status: lean
lean: TopologyByExample.HomogeneousCut.locallyConnected_of_cut
---
## Statement

Let $X$ be a regular [countable dense homogeneous](../properties/countable-dense-homogeneous.md)
space with a [cut point](../properties/has-cut-point.md).
If $X$ is a continuous image of a Polish space, then $X$ is
[locally connected](../properties/locally-connected.md).

## Proof

The parametrisation makes $X$ separable, and countable dense homogeneity
then gives [closed points](separable-cdh-implies-t1.md).
Since $X$ is connected, [homogeneity of its component](separable-cdh-homogeneous-components.md)
makes $X$ homogeneous. The [line theorem](homogeneous-analytic-cut-line.md)
identifies $X$ with the real line, where open intervals form a basis
of connected neighbourhoods. $\blacksquare$
