---
name: 'Partial lifts of abelian fundamental groups in spaces with compact point closures, countable separation in the quotient and a countable dispersion set'
kind: implication
hypotheses: [compact-point-closures, countable-closed-point-separation, has-countable-dispersion-set, abelian-fundamental-group]
conclusion: partial-lifts
status: lean
lean: TopologyByExample.CurveRank.Reduction.lifts_of_abelian
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.lifts_of_abelian
    (TopologyByExample.CountableClosedPointSeparation.reduction h2 h1 (.inr h3))
---
## Statement

Let $X$ have [compact point closures](../properties/compact-point-closures.md),
[countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ has [abelian fundamental groups](../properties/abelian-fundamental-group.md),
then they admit [partial lifts](../properties/partial-lifts.md).

## Proof

The [graph of closed specialisation in the quotient](compact-point-closures-quotient-circle-test.md)
compares $X$ with a Hausdorff space $Y$ having a countable dispersion set.
The comparison satisfies the [circle criteria for partial lifts](curve-abelian-partial-lifts.md).
In fact each fundamental group is trivial or infinite cyclic, hence free. $\blacksquare$
