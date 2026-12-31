---
name: 'Selection at infinity over collectionwise Hausdorff D-spaces of pointwise countable type'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.collectionwise-hausdorff, ~arg1.van-douwen-d-space, ~arg1.pointwise-countable-type, ~arg1.frechet-urysohn, result.frechet-urysohn]
  - [~arg1.collectionwise-hausdorff, ~arg1.van-douwen-d-space, ~arg1.pointwise-countable-type, ~arg1.countable-tightness, ~result.alpha-4, arg1.weakly-locally-compact]
  - [~arg1.collectionwise-hausdorff, ~arg1.van-douwen-d-space, ~arg1.pointwise-countable-type, ~result.alpha-4, ~arg1.alpha-1, result.alpha-1]
  - [~arg1.collectionwise-hausdorff, ~arg1.van-douwen-d-space, ~arg1.pointwise-countable-type, ~result.alpha-4, ~arg1.alpha-1-5, result.alpha-1-5]
  - [~arg1.collectionwise-hausdorff, ~arg1.van-douwen-d-space, ~arg1.pointwise-countable-type, ~result.alpha-4, ~arg1.alpha-2, result.alpha-2]
  - [~arg1.collectionwise-hausdorff, ~arg1.van-douwen-d-space, ~arg1.pointwise-countable-type, ~result.alpha-4, ~arg1.alpha-3, result.alpha-3]
status: lean
lean: TopologyByExample.OnePointTests.support_dSpace
lean_proof: >-
  ⟨fun c d p f ↦ @TopologyByExample.OnePointTests.frechet_type_dSpace X t c f d p,
  fun c d p h a ↦ @TopologyByExample.OnePointTests.local_type_dSpace X t c h a d p,
  fun c d p a ↦ @TopologyByExample.OnePointTests.alpha_type_dSpace X t c a d p .one,
  fun c d p a ↦ @TopologyByExample.OnePointTests.alpha_type_dSpace X t c a d p .half,
  fun c d p a ↦ @TopologyByExample.OnePointTests.alpha_type_dSpace X t c a d p .two,
  fun c d p a ↦ @TopologyByExample.OnePointTests.alpha_type_dSpace X t c a d p .three⟩
---
## Statement

Let $X$ be a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
of [pointwise countable type](../properties/pointwise-countable-type.md).
Write $X^*$ for its [one-point compactification](../operators/one-point-compactification.md).

* If $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md), so is $X^*$.
* If $X$ has [countable tightness](../properties/countable-tightness.md)
  and $X^*$ has [$\alpha_4$](../properties/alpha-4.md), then $X$ is
  [weakly locally compact](../properties/weakly-locally-compact.md).
* If $X^*$ has $\alpha_4$, then each of
  [$\alpha_1$](../properties/alpha-1.md),
  [$\alpha_{1.5}$](../properties/alpha-1-5.md),
  [$\alpha_2$](../properties/alpha-2.md) and
  [$\alpha_3$](../properties/alpha-3.md) passes from $X$ to $X^*$.

## Proof

Under countable tightness of $X$,
[$X^*$ also has countable tightness](one-point-van-douwen-d-space-countable-properties.md).
Thus any set accumulating at infinity contains a countable subset
still accumulating there. By the
[closed separable subspace argument](one-point-collectionwise-d-space-separable-support.md)
this subset contains a sequence converging to infinity.

This proves the first assertion, since the Fréchet–Urysohn property
gives countable tightness and the ordinary points lie in the open
subspace $X$. For the second, every compact subset of $X$ has
[compact closure](van-douwen-d-space-cwh-weak-implies-locally-relatively-compact.md).
The [compact neighbourhood test](one-point-alpha-4-compact-neighbourhood-test.md)
therefore applies to each compact witness of countable character.

For the last assertion, the same closed separable subspace argument
gives a countable base on each countable trace at infinity. Apply
[selection on countable traces](one-point-countable-traces-selection.md).
$\blacksquare$
