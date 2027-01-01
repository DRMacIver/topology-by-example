---
name: 'Finite generation of fundamental groups from Euler characteristic zero in collectionwise Hausdorff T₀ spaces with compact point closures and a countable dispersion set'
kind: implication
hypotheses: [compact-point-closures, t0, collectionwise-hausdorff, has-countable-dispersion-set, euler-characteristic-zero]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.CurveRank.Reduction.fg_of_euler
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.fg_of_euler
    (TopologyByExample.CompactPointClosures.rank_cwh h1 (.inr h4))
---
## Statement

Let $X$ be a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md) [$T_0$](../properties/t0.md)
space with [compact point closures](../properties/compact-point-closures.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ has [Euler characteristic zero](../properties/euler-characteristic-zero.md),
then it has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).

## Proof

Use the [graph of closed specialisation](compact-point-closures-collectionwise-hausdorff-circle-test.md)
to compare $X$ with the Hausdorff space $Y$ of closed points.
The first rational homology group is finite-dimensional by the
definition of Euler characteristic zero.
The [circle criterion](curve-free-fundamental-groups.md)
therefore gives free fundamental groups. All their countable subgroups
are free by Nielsen–Schreier, so the
[finite Betti number criterion](countable-subgroups-finite-betti.md) applies. $\blacksquare$
