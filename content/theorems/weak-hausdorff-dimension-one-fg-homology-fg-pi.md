---
name: 'Finite generation of fundamental groups from integral homology in weak Hausdorff spaces of dimension at most one'
kind: implication
hypotheses: [weak-hausdorff, dim-at-most-one, finitely-generated-homology]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.CurveRank.Reduction.fg_of_homology
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.fg_of_homology
    (TopologyByExample.CurveRank.Test.reduction TopologyByExample.CurveRank.of_weak)
---
## Statement

Let $X$ be a [weak Hausdorff](../properties/weak-hausdorff.md) space of
[dimension at most one](../properties/dim-at-most-one.md).
If $X$ has [finitely generated homology](../properties/finitely-generated-homology.md),
then it has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).

## Proof

The integral first homology group is finitely generated.
The [circle criterion](curve-free-fundamental-groups.md)
therefore gives free fundamental groups. They are
[finitely generated](free-fundamental-group-fg-first-homology.md)
because abelianisation preserves the rank of a free group. $\blacksquare$
