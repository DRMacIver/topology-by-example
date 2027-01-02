---
name: 'Local homotopy of parallel paths from Euler characteristic zero in spaces with unique sequential limits and a countable dispersion set'
kind: implication
hypotheses: [unique-sequential-limits, has-countable-dispersion-set, euler-characteristic-zero]
conclusion: local-path-homotopy
status: lean
lean: TopologyByExample.CurveRank.Reduction.parallel_of_euler
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.parallel_of_euler
    (TopologyByExample.CurveRank.Test.reduction TopologyByExample.CurveRank.of_dispersion)
---
## Statement

Suppose $X$ has [unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ has [Euler characteristic zero](../properties/euler-characteristic-zero.md),
then it has [local homotopy of parallel paths](../properties/local-path-homotopy.md).

## Proof

The first rational homology group is finite-dimensional by the
definition of Euler characteristic zero.
The [two open sets](curve-two-parallel-open-sets.md) cover $X$,
and in either set parallel paths are homotopic in $X$ relative to
their endpoints. The set containing a given point can serve as its
neighbourhood. $\blacksquare$
