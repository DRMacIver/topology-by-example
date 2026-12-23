---
name: "Thin level cone over the uniform-height cone over the layered topology over a dense subspace of the absolute of the Cantor set, with the order given by a zigzag of binary trees"
construction:
  operator: thin-level-cone
  args: [uniform-cone-layered-separated-separable-zigzag-trees]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.LevelCone TopologyByExample.ThinLevels (TopologyByExample.UniformCone (TopologyByExample.Layered (TopologyByExample.LayerBases.SmallBase.layer TopologyByExample.LayerBases.CantorAbsolute (TopologyByExample.Hanging TopologyByExample.Fence TopologyByExample.BinaryTree))))"
  module: TopologyByExample.Spaces.LevelConeSpaces
forms:
  subject: "the thin level cone over the uniform-height cone over the layered topology over a dense subspace of the absolute of the Cantor set, with the order given by a zigzag of binary trees"
---
## Definition

Let $X$ be the [layered topology over a dense subspace of the absolute of the Cantor set, with the order given by a zigzag of binary trees](../layered-separated-separable-zigzag-trees/index.md), and let $C_u(X)$ be the [uniform-height cone over $X$](../uniform-cone-layered-separated-separable-zigzag-trees/index.md). The space is the [thin level cone](../../operators/thin-level-cone.md) $\Lambda(C_u(X))$ over $C_u(X)$.

## Description

The cone is [strongly connected](../../theorems/thin-level-cone-strongly-connected.md), that is, every continuous real function on it is constant. So it is [connected](../../theorems/strongly-connected-implies-connected.md) and [pseudocompact](../../theorems/strongly-connected-implies-pseudocompact.md), but [not functionally Hausdorff](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md). Since $C_u(X)$ is [Urysohn](../../theorems/uniform-cone-urysohn.md) and [semiregular](../../theorems/uniform-cone-semiregular.md), the cone is [Urysohn](../../theorems/thin-level-cone-separation.md) and [semiregular](../../theorems/thin-level-cone-separation.md), but it is [not regular](../../theorems/thin-level-cone-not-regular.md).

The space $C_u(X)$ is [separable](../../theorems/uniform-cone-separable.md) but [not countably tight](../../theorems/uniform-cone-countable-tightness-reflection.md), since [$X$ is not](../../families/layered-topologies/values/countable-tightness.md), and the same holds for the cone: it has a [countable dense subset](../../theorems/thin-level-cone-density.md), and it [does not have countable tightness](../../theorems/thin-level-cone-bases.md). The space $C_u(X)$ is [countably metacompact](../../theorems/uniform-cone-countably-metacompact.md) but [not metacompact](../../theorems/uniform-cone-metacompact.md), and so the cone is [countably metacompact](../../theorems/thin-level-cone-coverings.md) but [not metacompact](../../theorems/thin-level-cone-coverings.md). It is [not countably compact](../../theorems/thin-level-cone-compactness.md), and it is [a countable union of nowhere dense sets](../../theorems/thin-level-cone-category.md).
