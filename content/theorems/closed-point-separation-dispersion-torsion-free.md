---
name: 'Torsion-free fundamental groups in spaces with compact point closures, countable separation in the quotient and a countable dispersion set'
kind: implication
hypotheses: [compact-point-closures, countable-closed-point-separation, has-countable-dispersion-set]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CurveRank.Reduction.torsionFreeFundamental
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.torsionFreeFundamental
    (TopologyByExample.CountableClosedPointSeparation.reduction h2 h1 (.inr h3))
---
## Statement

Let $X$ have [compact point closures](../properties/compact-point-closures.md),
[countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

The [graph of closed specialisation in the quotient](compact-point-closures-quotient-circle-test.md)
compares $X$ with a Hausdorff space $Y$ having a countable dispersion set.
The [fundamental groups of $Y$ are torsion-free](unique-limits-dispersion-torsion-free.md).
They are isomorphic to those of $X$ by homotopy invariance and
[invariance under a change of topology preserving sequences and their limits](sequential-equivalence-homotopy-groups.md). $\blacksquare$
