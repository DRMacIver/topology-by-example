---
name: 'Local homotopy of parallel paths from Euler characteristic zero in pseudonormal T₀ spaces with compact point closures and a countable dispersion set'
kind: implication
hypotheses: [compact-point-closures, pseudonormal, t0, has-countable-dispersion-set, euler-characteristic-zero]
conclusion: local-path-homotopy
status: lean
lean: TopologyByExample.CurveRank.Reduction.parallel_of_euler
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.parallel_of_euler
    (TopologyByExample.CompactPointClosures.rank_pseudo h1
    TopologyByExample.CompactPointClosures.fibres_t0 (.inr h4))
---
## Statement

Let $X$ be a [pseudonormal](../properties/pseudonormal.md) [$T_0$](../properties/t0.md) space with
[compact point closures](../properties/compact-point-closures.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ has [Euler characteristic zero](../properties/euler-characteristic-zero.md),
then it has [local homotopy of parallel paths](../properties/local-path-homotopy.md).

## Proof

Indistinguishability classes are singletons by the $T_0$ axiom.
The [retraction in the Kolmogorov quotient](pseudonormal-compact-points-curve-test.md)
gives a homotopy equivalence to a Hausdorff space $Y$.
The first rational homology group is finite-dimensional by the
definition of Euler characteristic zero.
The [two open sets](curve-two-parallel-open-sets.md) cover $X$,
and in either set parallel paths are homotopic in $X$ relative to
their endpoints. The set containing a given point can serve as its
neighbourhood. $\blacksquare$
