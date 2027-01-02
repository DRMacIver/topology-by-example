---
name: 'Local homotopy of parallel paths from finite generation of homology in weak Hausdorff spaces of dimension at most one'
kind: implication
hypotheses: [weak-hausdorff, dim-at-most-one, finitely-generated-homology]
conclusion: local-path-homotopy
status: lean
lean: TopologyByExample.CurveRank.Reduction.parallel_of_homology
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.parallel_of_homology
    (TopologyByExample.CurveRank.Test.reduction TopologyByExample.CurveRank.of_weak)
---
## Statement

Let $X$ be a [weak Hausdorff](../properties/weak-hausdorff.md) space of
[dimension at most one](../properties/dim-at-most-one.md).
If $X$ has [finitely generated homology](../properties/finitely-generated-homology.md),
then it has [local homotopy of parallel paths](../properties/local-path-homotopy.md).

## Proof

The integral first homology group is finitely generated.
The [two open sets](curve-two-parallel-open-sets.md) cover $X$,
and in either set parallel paths are homotopic in $X$ relative to
their endpoints. The set containing a given point can serve as its
neighbourhood. $\blacksquare$
