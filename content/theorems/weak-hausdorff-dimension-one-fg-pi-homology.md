---
name: "Finite generation of homology from the fundamental group in weak Hausdorff spaces of dimension at most one"
kind: implication
hypotheses: [weak-hausdorff, dim-at-most-one, path-connected, finitely-generated-fundamental-group]
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.CurveRank.weak_fg_homology
---
## Statement

Let $X$ be a [weak Hausdorff](../properties/weak-hausdorff.md) space of
[dimension at most one](../properties/dim-at-most-one.md).
If $X$ is [path connected](../properties/path-connected.md) with
[finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md),
it has [finitely generated total homology](../properties/finitely-generated-homology.md).

## Proof

The empty space has zero homology. Otherwise $H_0(X;\mathbb Z)\cong\mathbb Z$
and, by the Hurewicz theorem in degree one, $H_1(X;\mathbb Z)$ is the
abelianisation of the fundamental group and is therefore finitely generated.
The [higher integral homology groups](weak-hausdorff-dimension-one-higher-homology.md) vanish. $\blacksquare$
