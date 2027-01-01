---
name: 'Partial lifts from finite generation of integral homology in pseudonormal spaces with compact point closures, a countable dispersion set and a countable homeomorphism group'
kind: implication
hypotheses: [compact-point-closures, pseudonormal, countable-homeomorphism-group, has-countable-dispersion-set, finitely-generated-homology]
conclusion: partial-lifts
status: lean
lean: TopologyByExample.CurveRank.Reduction.lifts_of_homology
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.lifts_of_homology
    (TopologyByExample.CompactPointClosures.rank_pseudo h1
    TopologyByExample.CompactPointClosures.fibres_countable (.inr h4))
---
## Statement

Let $X$ be a [pseudonormal](../properties/pseudonormal.md) space with
[compact point closures](../properties/compact-point-closures.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Suppose the [homeomorphism group](../properties/countable-homeomorphism-group.md) is countable.
If $X$ has [finitely generated homology](../properties/finitely-generated-homology.md),
then its fundamental groups admit [partial lifts](../properties/partial-lifts.md).

## Proof

Every class of indistinguishable points is
[countable](countable-homeomorphism-group-finite-inseparable-points.md) by the hypothesis on homeomorphisms.
The [retraction in the Kolmogorov quotient](pseudonormal-compact-points-curve-test.md)
gives a homotopy equivalence to a Hausdorff space $Y$.
The integral first homology group is finitely generated.
The [circle criterion](curve-free-fundamental-groups.md)
therefore gives free fundamental groups.
A free group admits a section of the canonical projection from
the free group on its elements. Choose a preimage of each basis
element and extend by freeness. This gives partial lifts on all finite
multiplication tables. $\blacksquare$
