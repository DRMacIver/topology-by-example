---
name: "One-dimensional compact tests by moving to closed points"
kind: general
concerns:
  properties: [dim-at-most-one, has-countable-dispersion-set, collectionwise-hausdorff, pseudonormal]
status: lean
lean: TopologyByExample.CurveTests.Separates.factors
---
## Statement

Suppose every point of $X$ has a [closed specialisation](closed-specialisations-countable-discrete.md) and closed
points can be separated by disjoint open sets from countable closed
discrete sets missing them. If [$\dim X\le1$](../properties/dim-at-most-one.md) or $X$ has a [countable
dispersion set](../properties/has-countable-dispersion-set.md), then $X$ passes the
[one-dimensional compact test](compact-curve-test-homotopy.md).

## Proof

For $f:A\to X$ continuous on a compact metrizable locally connected
space, choose a closed specialisation $r(a)$ of $f(a)$ at each point.
The [continuity theorem](closed-specialisations-countable-discrete.md)
applies since metrizable spaces are sequential.
The compact set $K=r(A)$ is Hausdorff by the separation hypothesis
for singletons. It [inherits the dimension bound](compact-closed-points-dimension.md)
in the first case. In the second case the dispersion set restricts
to one on $K$, so again
[$\dim K\le1$](sigma-compact-regular-t1-cds-implies-dim-at-most-one.md).

The map $r$ factors through $K$. Keep $f$ until time $1$ and use
$r$ at time $1$. This gives a continuous homotopy, since the
preimage of an open set $U$ is
$$
[0,1)\times f^{-1}U\ \cup\ [0,1]\times r^{-1}U
$$
by the specialisation property. $\blacksquare$
