---
name: Positive homotopy groups of spaces with at most three points
kind: general
concerns:
  properties: [at-least-four-points, aspherical, finite-fundamental-group, torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.SmallHomotopy.trivial
---
## Statement

If $X$ has fewer than [four points](../properties/at-least-four-points.md),
then $\pi_n(X,x)$ is trivial for every $x\in X$ and every $n\ge 1$.

## Proof

The path component of $x$ is connected and has at most three points,
so is [biconnected](connected-not-at-least-four-points-implies-biconnected.md).
Its [positive homotopy groups are trivial](biconnected-positive-homotopy-groups.md).
Every map of the $n$-cube sending its boundary to $x$ has image in this
component, since the cube is path connected and $n\ge 1$. The contraction
there relative to the boundary is also a contraction in $X$.
$\blacksquare$
