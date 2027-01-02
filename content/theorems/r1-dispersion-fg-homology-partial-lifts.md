---
name: 'Partial lifts from finite generation of integral homology in preregular spaces with a countable dispersion set'
kind: implication
hypotheses: [r1, has-countable-dispersion-set, finitely-generated-homology]
conclusion: partial-lifts
status: lean
lean: TopologyByExample.CurveRank.Reduction.lifts_of_homology
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.lifts_of_homology
    (TopologyByExample.CurveRank.r1_reduction (.inr h2))
---
## Statement

Let $X$ be a [preregular](../properties/r1.md) space with
a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ has [finitely generated homology](../properties/finitely-generated-homology.md),
then its fundamental groups admit [partial lifts](../properties/partial-lifts.md).

## Proof

The [Kolmogorov quotient](preregular-circle-test.md) is Hausdorff
and inherits the countable dispersion set. Its projection is a
homotopy equivalence with closed fibres.
The integral first homology group is finitely generated.
The [circle criterion](curve-free-fundamental-groups.md)
therefore gives free fundamental groups.
A free group admits a section of the canonical projection from
the free group on its elements. Choose a preimage of each basis
element and extend by freeness. This gives partial lifts on all finite
multiplication tables. $\blacksquare$
