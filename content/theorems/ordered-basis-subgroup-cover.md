---
name: Subgroup covers in spaces with a basis of path-connected ordered sets
kind: general
concerns:
  properties: [locally-orderable, path-connected, locally-path-connected]
status: lean
lean: TopologyByExample.LocalOrderCover.subgroup_cover
---
## Statement

Suppose $X$ is [path connected](../properties/path-connected.md)
and [locally path connected](../properties/locally-path-connected.md),
with a basis of open path-connected
[linearly orderable](../properties/linearly-orderable.md) sets.
For $x\in X$ and every subgroup $H$ of $\pi_1(X,x)$, there is a
path-connected [locally orderable](../properties/locally-orderable.md)
covering space $B\to X$ whose fundamental group at each point is
isomorphic to $H$.

## Proof

Every basic neighbourhood is simply connected. Indeed a loop in an
ordered space has compact connected image, which is a point or an
arc. In particular two paths with the same endpoints in one such
neighbourhood are homotopic relative to their endpoints.

The based path classes out of $x$, with neighbourhoods given by
appending paths in these basic sets, therefore give the universal
cover. Quotient by the action of $H$ by prepending loops. The result
is a path-connected intermediate cover $B\to X$. Its own universal
cover has deck group $H$, so $\pi_1(B,b)\cong H$ at every $b\in B$.
The possible reversal of multiplication amounts to the isomorphism
with the opposite group given by inversion.

Inside any covering chart we may shrink its image to a basic ordered
neighbourhood and lift that neighbourhood back into the chart.
Thus $B$ is locally orderable. $\blacksquare$
