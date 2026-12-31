---
name: 'Selection at infinity over hemicompact collectionwise Hausdorff D-spaces'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.collectionwise-hausdorff, ~arg1.hemicompact, ~arg1.van-douwen-d-space, ~arg1.alpha-1, result.alpha-1]
  - [~arg1.collectionwise-hausdorff, ~arg1.hemicompact, ~arg1.van-douwen-d-space, ~arg1.alpha-1-5, result.alpha-1-5]
  - [~arg1.collectionwise-hausdorff, ~arg1.hemicompact, ~arg1.van-douwen-d-space, ~arg1.alpha-2, result.alpha-2]
  - [~arg1.collectionwise-hausdorff, ~arg1.hemicompact, ~arg1.van-douwen-d-space, ~arg1.alpha-3, result.alpha-3]
  - [~arg1.collectionwise-hausdorff, ~arg1.hemicompact, ~arg1.van-douwen-d-space, ~arg1.alpha-4, result.alpha-4]
  - [~arg1.collectionwise-hausdorff, ~arg1.hemicompact, ~arg1.van-douwen-d-space, ~arg1.countable-fan-tightness, result.countable-fan-tightness]
  - [~arg1.collectionwise-hausdorff, ~arg1.hemicompact, ~arg1.van-douwen-d-space, ~arg1.countable-strong-fan-tightness, result.countable-strong-fan-tightness]
  - [~arg1.collectionwise-hausdorff, ~arg1.hemicompact, ~arg1.van-douwen-d-space, ~arg1.radial, result.radial]
status: lean
lean: TopologyByExample.OnePointTests.base_dSpace
lean_proof: >-
  ⟨fun c h d ↦ (@TopologyByExample.OnePointTests.base_dSpace X t c h d).alpha .one,
  fun c h d ↦ (@TopologyByExample.OnePointTests.base_dSpace X t c h d).alpha .half,
  fun c h d ↦ (@TopologyByExample.OnePointTests.base_dSpace X t c h d).alpha .two,
  fun c h d ↦ (@TopologyByExample.OnePointTests.base_dSpace X t c h d).alpha .three,
  fun c h d ↦ (@TopologyByExample.OnePointTests.base_dSpace X t c h d).alpha .four,
  fun c h d ↦ (@TopologyByExample.OnePointTests.base_dSpace X t c h d).fan .fin,
  fun c h d ↦ (@TopologyByExample.OnePointTests.base_dSpace X t c h d).fan .one,
  fun c h d ↦ (@TopologyByExample.OnePointTests.base_dSpace X t c h d).radial⟩
---
## Statement

Let $X$ be a [hemicompact](../properties/hemicompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).
Each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md), [$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md), [$\alpha_4$](../properties/alpha-4.md),
[countable fan tightness](../properties/countable-fan-tightness.md),
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
and [radiality](../properties/radial.md) passes from $X$ to its
[one-point compactification](../operators/one-point-compactification.md).

## Proof

Each compact set has
[compact closure](van-douwen-d-space-cwh-weak-implies-locally-relatively-compact.md).
Closing the members of a countable cofinal family of compact sets
and taking their complements gives a countable neighbourhood base
at infinity. Apply the [selection test for such a base](one-point-countable-base-compact-closure.md).
$\blacksquare$
