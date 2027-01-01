---
name: 'Local homotopy of parallel paths from Euler characteristic zero in pseudonormal spaces with compact point closures, dimension at most one and a countable homeomorphism group'
kind: implication
hypotheses: [compact-point-closures, pseudonormal, countable-homeomorphism-group, dim-at-most-one, euler-characteristic-zero]
conclusion: local-path-homotopy
status: lean
lean: TopologyByExample.CurveRank.Reduction.parallel_of_euler
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.parallel_of_euler
    (TopologyByExample.CompactPointClosures.rank_pseudo h1
    TopologyByExample.CompactPointClosures.fibres_countable (.inl h4))
---
## Statement

Let $X$ be a [pseudonormal](../properties/pseudonormal.md) space with
[compact point closures](../properties/compact-point-closures.md)
and [dimension at most one](../properties/dim-at-most-one.md).
Suppose the [homeomorphism group](../properties/countable-homeomorphism-group.md) is countable.
If $X$ has [Euler characteristic zero](../properties/euler-characteristic-zero.md),
then it has [local homotopy of parallel paths](../properties/local-path-homotopy.md).

## Proof

Every class of indistinguishable points is
[countable](countable-homeomorphism-group-finite-inseparable-points.md) by the hypothesis on homeomorphisms.
The [retraction in the Kolmogorov quotient](pseudonormal-compact-points-curve-test.md)
gives a homotopy equivalence to a Hausdorff space $Y$.
The first rational homology group is finite-dimensional by the
definition of Euler characteristic zero.
The [two open sets](curve-two-parallel-open-sets.md) cover $X$,
and in either set parallel paths are homotopic in $X$ relative to
their endpoints. The set containing a given point can serve as its
neighbourhood. $\blacksquare$
