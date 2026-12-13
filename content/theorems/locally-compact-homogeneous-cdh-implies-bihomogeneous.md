---
name: Bihomogeneity of locally compact second-countable Hausdorff homogeneous countable dense homogeneous spaces
kind: implication
hypotheses: [second-countable, countable-dense-homogeneous, homogeneous, t2, locally-compact]
conclusion: bihomogeneous
status: lean
lean: TopologyByExample.PolishSpaces.homogeneous_cdh_bihomogeneous
---
## Statement

Every [locally compact](../properties/locally-compact.md)
[second-countable](../properties/second-countable.md) [Hausdorff](../properties/t2.md)
space $X$ that is both [homogeneous](../properties/homogeneous.md) and
[countable dense homogeneous](../properties/countable-dense-homogeneous.md) is
[bihomogeneous](../properties/bihomogeneous.md).

## Proof

If $X$ is totally disconnected it is
[zero-dimensional](t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional.md)
and hence totally separated. Homogeneity then gives
[strong 2-homogeneity](homogeneous-totally-separated-implies-strongly-2-homogeneous.md),
which suffices.

Otherwise homogeneity makes all the components nontrivial, so each is
[clopen and countable dense homogeneous](cdh-nontrivial-components.md).

Fix a component $C$. It is locally compact and Polish, so it is
[bihomogeneous](connected-locally-compact-polish-cdh-implies-bihomogeneous.md).
A swap of two points in $C$ extends by the identity outside $C$. For points
in different components, take a homeomorphism carrying the first point to
the second. Use its restriction to the first component, the inverse on the
second and the identity elsewhere. $\blacksquare$
