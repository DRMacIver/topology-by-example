---
name: "Thin level cone over the product of the layered topology over a dense subspace of the absolute of the Cantor set, with the order given by a bottom element with two binary trees above it and the Jones chain of Vaughan's space"
construction:
  operator: thin-level-cone
  args: [layered-separated-separable-rooted-trees-times-vaughan-chain]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.LevelCone TopologyByExample.ThinLevels (TopologyByExample.Layered (TopologyByExample.LayerBases.SmallBase.layer TopologyByExample.LayerBases.CantorAbsolute (TopologyByExample.Hanging TopologyByExample.Fork TopologyByExample.BinaryTree)) × TopologyByExample.VaughanChain)"
  module: TopologyByExample.Spaces.LevelConeSpaces
forms:
  subject: "the thin level cone over the product of the layered topology over a dense subspace of the absolute of the Cantor set, with the order given by a bottom element with two binary trees above it and the Jones chain of Vaughan's space"
---
## Definition

Let $X$ be the [layered topology over a dense subspace of the absolute of the Cantor set, with the order given by a bottom element with two binary trees above it](../layered-separated-separable-rooted-trees/index.md), and let $Y$ be the [Jones chain of Vaughan's space](../vaughan-chain/index.md). The space is the [thin level cone](../../operators/thin-level-cone.md) $\Lambda(X\times Y)$ over the [product $X\times Y$](../layered-separated-separable-rooted-trees-times-vaughan-chain/index.md).

## Description

The cone is [strongly connected](../../theorems/thin-level-cone-strongly-connected.md), that is, every continuous real function on it is constant. So it is [connected](../../theorems/strongly-connected-implies-connected.md) and [pseudocompact](../../theorems/strongly-connected-implies-pseudocompact.md), but [not functionally Hausdorff](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md). The space $X$ is [Urysohn](../../theorems/totally-separated-implies-urysohn.md) and [semiregular](../../families/layered-topologies/values/semiregular.md). The space $Y$ is [regular](../vaughan-chain/regular.md) and [T₁](../vaughan-chain/t1.md), so it is also [Urysohn](../../theorems/t0-regular-implies-urysohn.md) and [semiregular](../../theorems/regular-implies-semiregular.md). Since $X\times Y$ is therefore [Urysohn](../../theorems/product-urysohn.md) and [semiregular](../../theorems/product-semiregular.md), the cone is [Urysohn](../../theorems/thin-level-cone-separation.md) and [semiregular](../../theorems/thin-level-cone-separation.md), but it is [not regular](../../theorems/thin-level-cone-not-regular.md).

The space $X\times Y$ is [not countably tight](../../theorems/product-countable-tightness-factors.md), since [$X$ is not](../../families/layered-topologies/values/countable-tightness.md), and neither is [the cone](../../theorems/thin-level-cone-bases.md). The cone is [not metacompact](../../theorems/thin-level-cone-coverings.md), since [$X\times Y$ is not](../../theorems/product-metacompact-first-factor.md), because [$X$ is not](../../families/layered-topologies/values/metacompact.md), and it is [a countable union of nowhere dense sets](../../theorems/thin-level-cone-category.md).
