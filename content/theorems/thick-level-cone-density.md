---
name: Separability and disjoint open sets in thick level cones
kind: transfer
operator: thick-level-cone
clauses:
  - [~arg1.separable, result.separable]
  - [~result.separable, arg1.separable]
  - [~arg1.countable-chain-condition, result.countable-chain-condition]
  - [~result.countable-chain-condition, arg1.countable-chain-condition]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.LevelCone.ccc_iff
lean_proof: "⟨(TopologyByExample.LevelCone.separableSpace_iff (L := TopologyByExample.ThickLevels) (X := X)).2, (TopologyByExample.LevelCone.separableSpace_iff (L := TopologyByExample.ThickLevels) (X := X)).1, (TopologyByExample.LevelCone.ccc_iff (L := TopologyByExample.ThickLevels) (X := X)).2, (TopologyByExample.LevelCone.ccc_iff (L := TopologyByExample.ThickLevels) (X := X)).1⟩"
---
## Statement

Let $X$ be a nonempty space. The [thick level cone](../operators/thick-level-cone.md) over $X$ is [separable](../properties/separable.md) if and only if $X$ is, and it satisfies the [countable chain condition](../properties/countable-chain-condition.md) if and only if $X$ does.

## Proof

The open subspace $X\times S^+$ is dense in $\Lambda^+(X)$, since every basic neighbourhood of the apex meets it. So $\Lambda^+(X)$ is separable, or satisfies the countable chain condition, if and only if $X\times S^+$ does.

The space $S^+$ is separable. If $X$ is separable, so is the product, and if $X$ satisfies the countable chain condition, then so does its [product with a separable space](product-countable-chain-condition-separable.md). Conversely, $X$ is a continuous image of the product, and both properties pass to continuous images. $\blacksquare$
