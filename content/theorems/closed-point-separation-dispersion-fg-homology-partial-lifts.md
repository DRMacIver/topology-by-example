---
name: 'Partial lifts from finite generation of integral homology in spaces with compact point closures, countable separation in the quotient and a countable dispersion set'
kind: implication
hypotheses: [compact-point-closures, countable-closed-point-separation, has-countable-dispersion-set, finitely-generated-homology]
conclusion: partial-lifts
status: lean
lean: TopologyByExample.CurveRank.Reduction.lifts_of_homology
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.lifts_of_homology
    (TopologyByExample.CountableClosedPointSeparation.reduction h2 h1 (.inr h3))
---
## Statement

Let $X$ have [compact point closures](../properties/compact-point-closures.md),
[countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ has [finitely generated homology](../properties/finitely-generated-homology.md),
then its fundamental groups admit [partial lifts](../properties/partial-lifts.md).

## Proof

The [graph of closed specialisation in the quotient](compact-point-closures-quotient-circle-test.md)
compares $X$ with a Hausdorff space $Y$ having a countable dispersion set.
The integral first homology group is finitely generated.
The [circle criterion](curve-free-fundamental-groups.md)
therefore gives free fundamental groups.
A free group admits a section of the canonical projection from
the free group on its elements. Choose a preimage of each basis
element and extend by freeness. This gives partial lifts on all finite
multiplication tables. $\blacksquare$
