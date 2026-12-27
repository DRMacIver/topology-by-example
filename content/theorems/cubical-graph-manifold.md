---
name: Euclidean charts on cubical quotients associated to graphs
kind: general
concerns:
  properties: [topological-manifold, cw-complex]
status: lean
lean: TopologyByExample.CubeManifold.base_manifold
---
## Statement

For a finite graph $\Gamma$ on $V$ and a sign group $G$ satisfying
the [clique condition](cubical-graph-cw.md), put
$$
F_\Gamma=\{u\in[0,\infty)^V:\{v:u_v>0\}\text{ is a clique of }\Gamma\}.
$$
If $F_\Gamma$ is homeomorphic to $\mathbb R^n$, the cubical quotient
$Z_\Gamma/G$ is a [topological manifold](../properties/topological-manifold.md).

## Proof

The open set of $Z_\Gamma$ on which no coordinate equals $-1$
is homeomorphic to $F_\Gamma$. In every coordinate apply
$t\mapsto(1-t)/(1+t)$, a homeomorphism from $(-1,1]$ to
$[0,\infty)$ carrying $1$ to zero. Translates of this open set by
the full sign group cover $Z_\Gamma$. The finite free action of $G$ gives a
covering projection, so these charts give local Euclidean charts
on the quotient. It is Hausdorff and second countable since the
projection is open and the equivalence relation is closed. $\blacksquare$
