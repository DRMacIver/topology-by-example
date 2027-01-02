---
name: 'Finite generation of abelian fundamental groups in spaces with compact point closures, countable separation in the quotient and dimension at most one'
kind: implication
hypotheses: [compact-point-closures, countable-closed-point-separation, dim-at-most-one, abelian-fundamental-group]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.CurveRank.Reduction.fg_of_abelian
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.fg_of_abelian
    (TopologyByExample.CountableClosedPointSeparation.reduction h2 h1 (.inl h3))
---
## Statement

Let $X$ have [compact point closures](../properties/compact-point-closures.md),
[countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md)
and [dimension at most one](../properties/dim-at-most-one.md).
If $X$ has [abelian fundamental groups](../properties/abelian-fundamental-group.md),
then it has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).

## Proof

The [graph of closed specialisation in the quotient](compact-point-closures-quotient-circle-test.md)
compares $X$ with a Hausdorff space $Y$ of dimension at most one.
The fundamental groups agree under
[passage to a topology with the same convergent sequences and limits](sequential-equivalence-homotopy-groups.md)
and under homotopy equivalence. In $Y$ every nontrivial abelian
fundamental group is [infinite cyclic](curve-one-circle-cyclic.md).
Thus at most one generator is needed at each basepoint. $\blacksquare$
