---
name: 'Finite generation of integral homology from the fundamental group in spaces with compact point closures, countable separation in the quotient and dimension at most one'
kind: implication
hypotheses: [compact-point-closures, countable-closed-point-separation, dim-at-most-one, path-connected, finitely-generated-fundamental-group]
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.CurveRank.Reduction.fg_homology
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.fg_homology
    (TopologyByExample.CountableClosedPointSeparation.reduction h2 h1 (.inl h3))
---
## Statement

Let $X$ have [compact point closures](../properties/compact-point-closures.md),
[countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md)
and [dimension at most one](../properties/dim-at-most-one.md).
If $X$ is [path connected](../properties/path-connected.md) with
[finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md),
then it has [finitely generated homology](../properties/finitely-generated-homology.md).

## Proof

The [graph of closed specialisation in the quotient](compact-point-closures-quotient-circle-test.md)
compares $X$ with a Hausdorff space $Y$ of dimension at most one.
The change of topology preserves paths and their homotopies because
their domains are metrisable. Hence it preserves path connectedness
and [fundamental groups](sequential-equivalence-homotopy-groups.md).
The subsequent homotopy equivalence preserves both as well.
Thus $Y$ has [finitely generated homology](weak-hausdorff-dimension-one-fg-pi-homology.md).
Homotopy invariance and [invariance of singular homology under the
change of topology](sequential-equivalence-singular-homology.md)
give the same conclusion for $X$. $\blacksquare$
