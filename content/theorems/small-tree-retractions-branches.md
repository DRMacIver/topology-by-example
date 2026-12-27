---
name: Approximating the identity by retractions onto points with two branches
kind: general
concerns:
  properties: [arc-connected, metrizable, nondegenerate]
status: lean
lean: TopologyByExample.Dendroids.twoBranches_retraction
---
## Statement

Suppose a metric space $X$ has at least two points and for every
$\delta>0$ admits a retraction onto a finite tree such that points
in the same fibre are less than $\delta$ apart. For every
$\varepsilon>0$ there is a nullhomotopic continuous idempotent $f:X\to X$ moving
every point by less than $\varepsilon$ such that every point of
$f(X)$ admits [two branches](two-branches-fixed-point.md) in $X$.

## Proof

Choose $\delta$ at most $\varepsilon/2$ and at most the distance
between two distinct points of $X$. A tree retraction $r$ as in
the statement moves each point by less than $\delta$, since $x$
and $r(x)$ lie in the same fibre. Its image is nondegenerate by
the choice of $\delta$.

[Trim the tree](finite-tree-trimming.md) by a retraction $s$ moving
each point less than $\varepsilon/2$. Each value of $s$ lies in
the interior of an arc of the tree, so the two branches of that
arc also lie in $X$. The composite $sr$ has the desired distance
bound and fixes its image. It factors through the finite tree,
which [contracts](no-circle-contraction.md), so it is nullhomotopic. $\blacksquare$
