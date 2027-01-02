---
name: 'Asphericity in spaces with compact point closures, countable separation in the quotient and a countable dispersion set'
kind: implication
hypotheses: [compact-point-closures, countable-closed-point-separation, has-countable-dispersion-set]
conclusion: aspherical
status: lean
lean: TopologyByExample.CurveRank.Reduction.aspherical
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.aspherical
    (TopologyByExample.CountableClosedPointSeparation.reduction h2 h1 (.inr h3))
---
## Statement

Let $X$ have [compact point closures](../properties/compact-point-closures.md),
[countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Then $X$ is [aspherical](../properties/aspherical.md).

## Proof

The [graph of closed specialisation in the quotient](compact-point-closures-quotient-circle-test.md)
compares $X$ with a Hausdorff space $Y$ having a countable dispersion set.
The [higher homotopy groups of $Y$ vanish](unique-limits-dispersion-aspherical.md).
These groups are invariant under the
[change of topology](sequential-equivalence-homotopy-groups.md) and
under homotopy equivalence. $\blacksquare$
