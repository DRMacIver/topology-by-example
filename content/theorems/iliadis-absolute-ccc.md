---
name: Countable chain condition and non-separability of Iliadis absolutes
kind: transfer
operator: iliadis-absolute
clauses:
  - [~arg1.t2, ~arg1.regular, ~arg1.countable-chain-condition, result.countable-chain-condition]
  - [~result.countable-chain-condition, arg1.countable-chain-condition]
  - [~result.separable, arg1.separable]
status: lean
lean: TopologyByExample.IliadisAbsolute.countableChainCondition
lean_proof: "⟨fun _ _ h ↦ TopologyByExample.IliadisAbsolute.countableChainCondition h, fun h ↦ Classical.byContradiction fun hnc ↦ TopologyByExample.IliadisAbsolute.not_countableChainCondition hnc h, fun h ↦ Classical.byContradiction fun hns ↦ TopologyByExample.IliadisAbsolute.not_separableSpace hns h⟩"
---
## Statement

Let $E(X)$ be the [Iliadis absolute](../operators/iliadis-absolute.md) of $X$. If $X$ is [Hausdorff](../properties/t2.md), [regular](../properties/regular.md), and satisfies the [countable chain condition](../properties/countable-chain-condition.md), then $E(X)$ satisfies the countable chain condition. Conversely, if $E(X)$ satisfies the countable chain condition (respectively, is [separable](../properties/separable.md)), then so does $X$.

## Proof

When $X$ is regular and Hausdorff, basic clopen preimages of nonempty regular open sets form a basis of $E(X)$, and two such basic sets are disjoint if and only if the underlying regular open sets in $X$ are disjoint; thus any cellular family in $E(X)$ induces an equally large cellular family in $X$. Conversely, the projection $\pi : E(X) \to X$ is a continuous surjection, so it pulls back cellular families and pushes forward countable dense subsets. $\blacksquare$
