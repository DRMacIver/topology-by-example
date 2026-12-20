---
name: A sequence of independent circles outside the finite graph case
kind: general
concerns:
  properties: [nondegenerate, connected, locally-path-connected, has-cut-point, weak-hausdorff, dim-at-most-one, unique-sequential-limits, has-countable-dispersion-set]
  spaces: [circle]
status: lean
lean: TopologyByExample.GraphRecognition.independent_sequence
---
## Statement

Let $X$ be nondegenerate, connected and locally path connected, with
no [cut points](../properties/has-cut-point.md). Suppose $X$ is
[weak Hausdorff](../properties/weak-hausdorff.md) of
[dimension at most one](../properties/dim-at-most-one.md), or has
[unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).

If $X$ is not homeomorphic to a finite graph, there is a sequence
of continuous injections $e_n:S^1\to X$ such that for every nonzero
commutative ring $R$ the circle classes $(e_n)_*[S^1]$ are linearly
independent in $H_1(X;R)$.

## Proof

Start with an injective path between two different points. Maintain a
path connected finite union $P_n$ of injective paths meeting only at
common endpoints. Subdivision makes any prescribed finite set in
$P_n$ into endpoints. If it fills $X$, the
[separation and gluing argument](finite-graph-recognition.md) makes
$X$ a finite graph. Otherwise the [arc extension](finite-graph-arc-extension.md)
gives a larger such union $P_{n+1}$ containing the image of an injective
circle map $e_n$ with a point outside $P_n$.

Every earlier image lies in $P_n$. Order the natural numbers in reverse
so that the point just found misses all later circles in that order.
[Independence of marked circles](independence-marked-circles.md) applies
with this same choice of maps for every $R$. $\blacksquare$
