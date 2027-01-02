---
name: 'Local homotopy of parallel paths from finite generation of homology in preregular spaces with a countable dispersion set'
kind: implication
hypotheses: [r1, has-countable-dispersion-set, finitely-generated-homology]
conclusion: local-path-homotopy
status: lean
lean: TopologyByExample.CurveRank.Reduction.parallel_of_homology
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.parallel_of_homology
    (TopologyByExample.CurveRank.r1_reduction (.inr h2))
---
## Statement

Let $X$ be a [preregular](../properties/r1.md) space with
a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ has [finitely generated homology](../properties/finitely-generated-homology.md),
then it has [local homotopy of parallel paths](../properties/local-path-homotopy.md).

## Proof

The [Kolmogorov quotient](preregular-circle-test.md) is Hausdorff
and inherits the countable dispersion set. Its projection is a
homotopy equivalence with closed fibres.
The integral first homology group is finitely generated.
The [two open sets](curve-two-parallel-open-sets.md) cover $X$,
and in either set parallel paths are homotopic in $X$ relative to
their endpoints. The set containing a given point can serve as its
neighbourhood. $\blacksquare$
