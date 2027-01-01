---
name: 'Local homotopy of parallel paths from Euler characteristic zero in collectionwise Hausdorff T₀ spaces with compact point closures and a countable dispersion set'
kind: implication
hypotheses: [compact-point-closures, t0, collectionwise-hausdorff, has-countable-dispersion-set, euler-characteristic-zero]
conclusion: local-path-homotopy
status: lean
lean: TopologyByExample.CurveRank.Reduction.parallel_of_euler
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.parallel_of_euler
    (TopologyByExample.CompactPointClosures.rank_cwh h1 (.inr h4))
---
## Statement

Let $X$ be a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md) [$T_0$](../properties/t0.md)
space with [compact point closures](../properties/compact-point-closures.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ has [Euler characteristic zero](../properties/euler-characteristic-zero.md),
then it has [local homotopy of parallel paths](../properties/local-path-homotopy.md).

## Proof

Use the [graph of closed specialisation](compact-point-closures-collectionwise-hausdorff-circle-test.md)
to compare $X$ with the Hausdorff space $Y$ of closed points.
The first rational homology group is finite-dimensional by the
definition of Euler characteristic zero.
The [two open sets](curve-two-parallel-open-sets.md) cover $X$,
and in either set parallel paths are homotopic in $X$ relative to
their endpoints. The set containing a given point can serve as its
neighbourhood. $\blacksquare$
