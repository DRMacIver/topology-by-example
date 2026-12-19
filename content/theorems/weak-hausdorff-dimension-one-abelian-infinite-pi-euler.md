---
name: "Vanishing Euler characteristic from an infinite abelian fundamental group in weak Hausdorff spaces of dimension at most one"
kind: implication
hypotheses: [weak-hausdorff, dim-at-most-one, path-connected, abelian-fundamental-group, ~finite-fundamental-group]
conclusion: euler-characteristic-zero
status: lean
lean: TopologyByExample.CurveRank.weak_euler_of_abelian
---
## Statement

Let $X$ be a [weak Hausdorff](../properties/weak-hausdorff.md) space of
[dimension at most one](../properties/dim-at-most-one.md).
If $X$ is [path connected](../properties/path-connected.md) with
[abelian fundamental group](../properties/abelian-fundamental-group.md)
that is [infinite](../properties/finite-fundamental-group.md) at some point,
it has [vanishing Euler characteristic](../properties/euler-characteristic-zero.md).

## Proof

Choose a point where the group is infinite. It is nontrivial and
abelian, so [the Euler characteristic vanishes](curve-euler-infinite-cyclic.md). $\blacksquare$
