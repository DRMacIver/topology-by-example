---
name: 'Finite generation of fundamental groups from integral homology in collectionwise Hausdorff T₀ spaces with compact point closures and dimension at most one'
kind: implication
hypotheses: [compact-point-closures, t0, collectionwise-hausdorff, dim-at-most-one, finitely-generated-homology]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.CurveRank.Reduction.fg_of_homology
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.fg_of_homology
    (TopologyByExample.CompactPointClosures.rank_cwh h1 (.inl h4))
---
## Statement

Let $X$ be a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md) [$T_0$](../properties/t0.md)
space with [compact point closures](../properties/compact-point-closures.md)
and [dimension at most one](../properties/dim-at-most-one.md).
If $X$ has [finitely generated homology](../properties/finitely-generated-homology.md),
then it has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).

## Proof

Use the [graph of closed specialisation](compact-point-closures-collectionwise-hausdorff-circle-test.md)
to compare $X$ with the Hausdorff space $Y$ of closed points.
The integral first homology group is finitely generated.
The [circle criterion](curve-free-fundamental-groups.md)
therefore gives free fundamental groups. They are
[finitely generated](free-fundamental-group-fg-first-homology.md)
because abelianisation preserves the rank of a free group. $\blacksquare$
