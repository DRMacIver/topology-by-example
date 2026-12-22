---
name: "Vanishing Euler characteristic and commutativity of the fundamental group in spaces with unique sequential limits and countable dispersion"
kind: implication
hypotheses: [unique-sequential-limits, has-countable-dispersion-set, path-connected, euler-characteristic-zero]
conclusion: abelian-fundamental-group
status: lean
lean: TopologyByExample.CurveRank.dispersion_abelian_of_euler
---
## Statement

Let $X$ be a space with [unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ is [path connected](../properties/path-connected.md) with
[vanishing Euler characteristic](../properties/euler-characteristic-zero.md),
it has [abelian fundamental group](../properties/abelian-fundamental-group.md).

## Proof

At each $x\in X$ the [Euler characteristic criterion](curve-euler-infinite-cyclic.md)
makes $\pi_1(X,x)$ infinite cyclic, hence abelian. For the empty space
the conclusion is vacuous. $\blacksquare$
