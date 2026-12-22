---
name: "Vanishing Euler characteristic from an infinite abelian fundamental group in spaces with unique sequential limits and countable dispersion"
kind: implication
hypotheses: [unique-sequential-limits, has-countable-dispersion-set, path-connected, abelian-fundamental-group, ~finite-fundamental-group]
conclusion: euler-characteristic-zero
status: lean
lean: TopologyByExample.CurveRank.dispersion_euler_of_abelian
---
## Statement

Let $X$ be a space with [unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ is [path connected](../properties/path-connected.md) with
[abelian fundamental group](../properties/abelian-fundamental-group.md)
that is [infinite](../properties/finite-fundamental-group.md) at some point,
it has [vanishing Euler characteristic](../properties/euler-characteristic-zero.md).

## Proof

Choose a point where the group is infinite. It is nontrivial and
abelian, so [the Euler characteristic vanishes](curve-euler-infinite-cyclic.md). $\blacksquare$
