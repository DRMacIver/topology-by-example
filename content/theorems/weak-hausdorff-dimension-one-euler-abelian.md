---
name: "Vanishing Euler characteristic and commutativity of the fundamental group in weak Hausdorff spaces of dimension at most one"
kind: implication
hypotheses: [weak-hausdorff, dim-at-most-one, path-connected, euler-characteristic-zero]
conclusion: abelian-fundamental-group
status: lean
lean: TopologyByExample.CurveRank.weak_abelian_of_euler
---
## Statement

Let $X$ be a [weak Hausdorff](../properties/weak-hausdorff.md) space of
[dimension at most one](../properties/dim-at-most-one.md).
If $X$ is [path connected](../properties/path-connected.md) with
[vanishing Euler characteristic](../properties/euler-characteristic-zero.md),
it has [abelian fundamental group](../properties/abelian-fundamental-group.md).

## Proof

At each $x\in X$ the [Euler characteristic criterion](curve-euler-infinite-cyclic.md)
makes $\pi_1(X,x)$ infinite cyclic, hence abelian. For the empty space
the conclusion is vacuous. $\blacksquare$
