---
name: Local real coordinates from one local cut point
kind: general
status: lean
lean: TopologyByExample.PolishSpaces.charts_of_homogeneous_local_cut
concerns:
  properties: [homogeneous, locally-path-connected, locally-one-euclidean]
---
## Statement

A point $x$ of $X$ is a *local cut point* if some connected open
neighbourhood $V$ of $x$ has $V\setminus\{x\}$ disconnected.

Suppose $X$ is a second countable, locally path connected Hausdorff
[Baire space](../properties/baire.md) without isolated points.
If $X$ is [homogeneous](../properties/homogeneous.md) and has a local
cut point, it is [locally $1$-Euclidean](../properties/locally-one-euclidean.md).

## Proof

By homogeneity every point is a local cut point. Fix a countable base
and a countable dense set $S$. For each basic open set and each pair of
distinct points of $S$ in the same path component of that set, choose an
[arc joining them](hausdorff-path-contains-arc.md) within the set.

*The chosen arcs cover $X$.* Given $x$, take $V$ as in the definition
and a separation of $V\setminus\{x\}$ into two nonempty relatively
open sets. Both are open in $X$ and both have $x$ in their closure,
since otherwise one would be clopen in $V$. Choose a basic open
neighbourhood of $x$ contained in $V$. The path component of $x$ in
that neighbourhood is open by local path connectedness, so it contains
points of $S$ on both sides of the separation. The chosen arc joining
two such points must pass through $x$.

*One arc supplies a chart.* The arcs are compact and hence closed.
By Baire category some arc $K$ has nonempty interior. Write $a,b$
for its endpoints. The open set $\operatorname{int}_X K\setminus\{a,b\}$
is nonempty, since a finite nonempty open set in a Hausdorff space
contains an isolated point. The parametrisation of $K$ identifies this
set with an open subset of $(0,1)$. Homogeneity carries the chart to
every point.
$\blacksquare$
