---
name: Finite graphs detected by first homology over one ring
kind: general
concerns:
  properties: [nondegenerate, connected, locally-path-connected, has-cut-point, weak-hausdorff, dim-at-most-one, unique-sequential-limits, has-countable-dispersion-set]
  spaces: [circle]
status: lean
lean: TopologyByExample.GraphRecognition.graph_of_rank_lt_aleph0
---
## Statement

Let $X$ be nondegenerate, connected and locally path connected, with
no [cut points](../properties/has-cut-point.md). Suppose $X$ is
[weak Hausdorff](../properties/weak-hausdorff.md) of
[dimension at most one](../properties/dim-at-most-one.md), or has
[unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).

If $H_1(X;R)$ has finite rank over some nonzero commutative ring $R$,
then $X$ is homeomorphic to a finite graph. Here rank is the supremum
of the cardinalities of linearly independent families.

## Proof

Otherwise the [sequence of independent circles](finite-graph-or-independent-circles.md)
gives a countably infinite independent family in $H_1(X;R)$, a
contradiction. $\blacksquare$
