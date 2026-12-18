---
name: Local real coordinates from a countable dispersion set
kind: implication
hypotheses: [completely-metrizable, locally-connected, homogeneous, has-countable-dispersion-set, ~has-isolated-point]
conclusion: locally-one-euclidean
status: lean
lean: TopologyByExample.PolishSpaces.charts_of_homogeneous_dispersion
---
## Statement

Every [homogeneous](../properties/homogeneous.md), locally connected,
completely metrizable space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
and no isolated points is [locally $1$-Euclidean](../properties/locally-one-euclidean.md).

## Proof

Suppose $X$ is nonempty and let $D$ be a countable dispersion set.
By Baire category, $X\setminus D$ is dense. Let $U$ be a component of $X$.
It is open by local connectedness and has more than one point. The dense
subspace $U\setminus D$ is totally disconnected, so it has a separation
into nonempty sets $A$ and $B$. Their closures cover $U$ and meet by
connectedness. The intersection $F$ of the closures lies in $D$.

The countable closed set $F$ has an isolated point $x$ by Baire category.
Take a connected open neighbourhood $V$ of $x$ missing the other points
of $F$. Then $V\setminus\{x\}$ is disconnected, since the two closures
separate it. Such a point $x$ is a *local cut point*. By homogeneity every
point is a local cut point.

The space is [separable](locally-connected-dispersion-no-isolated-implies-separable.md)
and [locally path connected](completely-metrizable-locally-connected-implies-locally-path-connected.md).
Fix a countable dense set $S$ and a countable base. In each basic open set
choose one arc between each pair of distinct points of $S$ in the same path
component. These countably many arcs cover $X$. Indeed, given a point $x$,
choose a connected open $V$ as above and a basic neighbourhood of $x$ inside
$V$. The path component of $x$ in that neighbourhood is open. It meets both
sides of the separation of $V\setminus\{x\}$, since the closure of each
side in $V$ contains $x$. Choose points of $S$ on the two sides in this
component. The chosen arc joining them must contain $x$.

The arcs are closed. By Baire category one has nonempty interior in $X$.
Remove the two endpoints from this interior. The resulting open set is
nonempty, since $X$ has no isolated points, and is homeomorphic to an
open subset of $\mathbb R$. Homogeneity transports the chart to every
point. $\blacksquare$
