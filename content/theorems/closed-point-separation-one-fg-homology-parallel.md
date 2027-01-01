---
name: 'Local homotopy of parallel paths from finite generation of homology in spaces with compact point closures, countable separation in the quotient and dimension at most one'
kind: implication
hypotheses: [compact-point-closures, countable-closed-point-separation, dim-at-most-one, finitely-generated-homology]
conclusion: local-path-homotopy
status: lean
lean: TopologyByExample.CurveRank.Reduction.parallel_of_homology
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.parallel_of_homology
    (TopologyByExample.CountableClosedPointSeparation.reduction h2 h1 (.inl h3))
---
## Statement

Let $X$ have [compact point closures](../properties/compact-point-closures.md),
[countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md)
and [dimension at most one](../properties/dim-at-most-one.md).
If $X$ has [finitely generated homology](../properties/finitely-generated-homology.md),
then it has [local homotopy of parallel paths](../properties/local-path-homotopy.md).

## Proof

The [graph of closed specialisation in the quotient](compact-point-closures-quotient-circle-test.md)
compares $X$ with a Hausdorff space $Y$ of dimension at most one.
The integral first homology group is finitely generated.
The [two open sets](curve-two-parallel-open-sets.md) cover $X$,
and in either set parallel paths are homotopic in $X$ relative to
their endpoints. The set containing a given point can serve as its
neighbourhood. $\blacksquare$
