---
name: 'Strategic $k$-Menger selection at infinity over collectionwise Hausdorff D-spaces'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.collectionwise-hausdorff, ~arg1.van-douwen-d-space, ~arg1.strategically-k-menger, ~arg1.k1-space, ~arg1.alpha-1, result.alpha-1]
  - [~arg1.collectionwise-hausdorff, ~arg1.van-douwen-d-space, ~arg1.strategically-k-menger, ~arg1.k1-space, ~arg1.alpha-1-5, result.alpha-1-5]
  - [~arg1.collectionwise-hausdorff, ~arg1.van-douwen-d-space, ~arg1.strategically-k-menger, ~arg1.k1-space, ~arg1.alpha-2, result.alpha-2]
  - [~arg1.collectionwise-hausdorff, ~arg1.van-douwen-d-space, ~arg1.strategically-k-menger, ~arg1.k1-space, ~arg1.alpha-3, result.alpha-3]
  - [~arg1.collectionwise-hausdorff, ~arg1.van-douwen-d-space, ~arg1.strategically-k-menger, ~arg1.k1-space, ~arg1.alpha-4, result.alpha-4]
  - [~arg1.collectionwise-hausdorff, ~arg1.van-douwen-d-space, ~arg1.strategically-k-menger, ~arg1.pseudoradial, ~arg1.alpha-1, result.alpha-1]
  - [~arg1.collectionwise-hausdorff, ~arg1.van-douwen-d-space, ~arg1.strategically-k-menger, ~arg1.pseudoradial, ~arg1.alpha-1-5, result.alpha-1-5]
  - [~arg1.collectionwise-hausdorff, ~arg1.van-douwen-d-space, ~arg1.strategically-k-menger, ~arg1.pseudoradial, ~arg1.alpha-2, result.alpha-2]
  - [~arg1.collectionwise-hausdorff, ~arg1.van-douwen-d-space, ~arg1.strategically-k-menger, ~arg1.pseudoradial, ~arg1.alpha-3, result.alpha-3]
  - [~arg1.collectionwise-hausdorff, ~arg1.van-douwen-d-space, ~arg1.strategically-k-menger, ~arg1.pseudoradial, ~arg1.alpha-4, result.alpha-4]
status: lean
lean: TopologyByExample.OnePointTests.game_dSpace
lean_proof: >-
  ⟨fun c d g k ↦ @TopologyByExample.OnePointTests.game_dSpace X t c d g (.inl k) .one,
  fun c d g k ↦ @TopologyByExample.OnePointTests.game_dSpace X t c d g (.inl k) .half,
  fun c d g k ↦ @TopologyByExample.OnePointTests.game_dSpace X t c d g (.inl k) .two,
  fun c d g k ↦ @TopologyByExample.OnePointTests.game_dSpace X t c d g (.inl k) .three,
  fun c d g k ↦ @TopologyByExample.OnePointTests.game_dSpace X t c d g (.inl k) .four,
  fun c d g p ↦ @TopologyByExample.OnePointTests.game_dSpace X t c d g (.inr p) .one,
  fun c d g p ↦ @TopologyByExample.OnePointTests.game_dSpace X t c d g (.inr p) .half,
  fun c d g p ↦ @TopologyByExample.OnePointTests.game_dSpace X t c d g (.inr p) .two,
  fun c d g p ↦ @TopologyByExample.OnePointTests.game_dSpace X t c d g (.inr p) .three,
  fun c d g p ↦ @TopologyByExample.OnePointTests.game_dSpace X t c d g (.inr p) .four⟩
---
## Statement

Suppose $X$ is a [strategically $k$-Menger](../properties/strategically-k-menger.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).
Suppose also that it is a [$k_1$-space](../properties/k1-space.md)
or [pseudoradial](../properties/pseudoradial.md).

Then each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md), [$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) and [$\alpha_4$](../properties/alpha-4.md)
passes from $X$ to its [one-point compactification](../operators/one-point-compactification.md).

## Proof

Every compact subset of $X$ has
[compact closure](van-douwen-d-space-cwh-weak-implies-locally-relatively-compact.md).
The complement of this closure is a neighbourhood of infinity.
Thus rows converging to infinity meet each ordinary compact set
in finitely many points. Apply the
[compact-finiteness test for strategic selection](one-point-alpha-compact-finite-test.md).
$\blacksquare$
