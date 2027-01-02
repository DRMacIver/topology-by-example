---
name: 'Finite generation of fundamental groups from integral homology in preregular spaces with a countable dispersion set'
kind: implication
hypotheses: [r1, has-countable-dispersion-set, finitely-generated-homology]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.CurveRank.Reduction.fg_of_homology
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.fg_of_homology
    (TopologyByExample.CurveRank.r1_reduction (.inr h2))
---
## Statement

Let $X$ be a [preregular](../properties/r1.md) space with
a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ has [finitely generated homology](../properties/finitely-generated-homology.md),
then it has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).

## Proof

The [Kolmogorov quotient](preregular-circle-test.md) is Hausdorff
and inherits the countable dispersion set. Its projection is a
homotopy equivalence with closed fibres.
The integral first homology group is finitely generated.
The [circle criterion](curve-free-fundamental-groups.md)
therefore gives free fundamental groups. They are
[finitely generated](free-fundamental-group-fg-first-homology.md)
because abelianisation preserves the rank of a free group. $\blacksquare$
