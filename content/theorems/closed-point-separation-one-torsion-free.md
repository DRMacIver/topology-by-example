---
name: 'Torsion-free fundamental groups in spaces with compact point closures, countable separation in the quotient and dimension at most one'
kind: implication
hypotheses: [compact-point-closures, countable-closed-point-separation, dim-at-most-one]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CurveRank.Reduction.torsionFreeFundamental
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.torsionFreeFundamental
    (TopologyByExample.CountableClosedPointSeparation.reduction h2 h1 (.inl h3))
---
## Statement

Let $X$ have [compact point closures](../properties/compact-point-closures.md),
[countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md)
and [dimension at most one](../properties/dim-at-most-one.md).
Then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

The [graph of closed specialisation in the quotient](compact-point-closures-quotient-circle-test.md)
compares $X$ with a Hausdorff space $Y$ of dimension at most one.
The [fundamental groups of $Y$ are torsion-free](weak-hausdorff-dimension-one-torsion-free.md).
They are isomorphic to those of $X$ by homotopy invariance and
[invariance under a change of topology preserving sequences and their limits](sequential-equivalence-homotopy-groups.md). $\blacksquare$
