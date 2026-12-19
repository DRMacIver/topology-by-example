---
name: A dimension bound from a closed cover by compact or locally connected pieces
kind: general
concerns: {properties: [completely-metrizable, separable, has-countable-dispersion-set, compact, connected, locally-connected, dim-at-most-one], spaces: [circle]}
status: lean
lean: TopologyByExample.NoSimpleClosedCurve.dimAtMostOne_of_closed_cover
---
## Statement

Let $X$ be a [Polish space](../properties/polish.md) with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
and no [circle](../spaces/circle/index.md).
Suppose $X$ has a countable closed cover in which each member is
either compact or connected and locally connected. Then $X$ has
[covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

Each compact member inherits a countable dispersion set by intersection
and hence has [dimension at most one](sigma-compact-regular-t1-cds-implies-dim-at-most-one.md).
Each remaining member is closed, hence Polish, and contains no circle.
It is connected and
[locally path connected](completely-metrizable-locally-connected-implies-locally-path-connected.md),
so it has [dimension at most one](no-circle-dimension.md)
by the argument with rooted arcs.
The [countable closed sum theorem](covering-dimension-countable-closed-sum.md)
gives the same bound for $X$. $\blacksquare$
