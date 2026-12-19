---
name: Components with cut points in regular analytic countable dense homogeneous spaces
kind: general
concerns:
  properties: [separable, countable-dense-homogeneous, regular, polish, has-cut-point]
status: lean
lean: TopologyByExample.HomogeneousCut.line_component
---
## Statement

Let $X$ be a [regular](../properties/regular.md)
[countable dense homogeneous](../properties/countable-dense-homogeneous.md)
space which is a continuous image of a [Polish space](../properties/polish.md).
Every component of $X$ having a cut point is homeomorphic to the
[real line](../spaces/real-line/index.md).

## Proof

Write $X=g(P)$ with $g$ continuous and $P$ Polish.
Thus $X$ is separable and [has closed points](separable-cdh-implies-t1.md).
A component $C$ is closed, so $g^{-1}(C)$ is a closed Polish subspace
and maps onto $C$. Now $C$ is regular, $T_1$ and
[homogeneous](separable-cdh-homogeneous-components.md).
Apply the [analytic line theorem](homogeneous-analytic-cut-line.md). $\blacksquare$
