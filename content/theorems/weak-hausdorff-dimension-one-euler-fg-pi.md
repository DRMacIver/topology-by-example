---
name: 'Finite generation of fundamental groups from Euler characteristic zero in weak Hausdorff spaces of dimension at most one'
kind: implication
hypotheses: [weak-hausdorff, dim-at-most-one, euler-characteristic-zero]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.CurveRank.Reduction.fg_of_euler
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.fg_of_euler
    (TopologyByExample.CurveRank.Test.reduction TopologyByExample.CurveRank.of_weak)
---
## Statement

Let $X$ be a [weak Hausdorff](../properties/weak-hausdorff.md) space of
[dimension at most one](../properties/dim-at-most-one.md).
If $X$ has [Euler characteristic zero](../properties/euler-characteristic-zero.md),
then it has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).

## Proof

The first rational homology group is finite-dimensional by the
definition of Euler characteristic zero.
The [circle criterion](curve-free-fundamental-groups.md)
therefore gives free fundamental groups. All their countable subgroups
are free by Nielsen–Schreier, so the
[finite Betti number criterion](countable-subgroups-finite-betti.md) applies. $\blacksquare$
