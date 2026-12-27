---
name: Cells of a cubical quotient associated to a graph
kind: general
concerns:
  properties: [cw-complex]
status: lean
lean: TopologyByExample.CubeManifold.cwComplexSpace
---
## Statement

Let $\Gamma$ be a finite graph on $V$. Form the subspace
$$
Z_\Gamma=\{x\in[-1,1]^V:\{v:|x_v|<1\}\text{ is a clique of }\Gamma\}.
$$
A clique is a set of pairwise adjacent vertices, possibly empty.
Let $G\leq\{\pm1\}^V$ act by coordinatewise multiplication. Suppose
that for each $g\in G\setminus\{1\}$ the set of coordinates it
reverses is not a clique. The orbit space $Z_\Gamma/G$ is a
[CW complex](../properties/cw-complex.md).

## Proof

The open cubes are indexed by a clique $T$ and fixed signs outside
$T$. A sign change carrying an open cube into itself can only reverse
coordinates in $T$, so the hypothesis makes it the identity.
The action is free, and each open cube embeds in the quotient.

Choose one cube from each orbit and use its closure followed by
the projection as a characteristic map. Boundary points belong to
cubes of strictly smaller dimension. The interiors are disjoint in
the quotient and cover it. The quotient is Hausdorff since $G$
is finite. The images of the closed cubes form a finite closed cover,
giving the weak topology. $\blacksquare$
