---
name: 'Finite generation of fundamental groups from Euler characteristic zero in preregular spaces with a countable dispersion set'
kind: implication
hypotheses: [r1, has-countable-dispersion-set, euler-characteristic-zero]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.CurveRank.Reduction.fg_of_euler
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.fg_of_euler
    (TopologyByExample.CurveRank.r1_reduction (.inr h2))
---
## Statement

Let $X$ be a [preregular](../properties/r1.md) space with
a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ has [Euler characteristic zero](../properties/euler-characteristic-zero.md),
then it has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).

## Proof

The [Kolmogorov quotient](preregular-circle-test.md) is Hausdorff
and inherits the countable dispersion set. Its projection is a
homotopy equivalence with closed fibres.
The first rational homology group is finite-dimensional by the
definition of Euler characteristic zero.
The [circle criterion](curve-free-fundamental-groups.md)
therefore gives free fundamental groups. All their countable subgroups
are free by Nielsen–Schreier, so the
[finite Betti number criterion](countable-subgroups-finite-betti.md) applies. $\blacksquare$
