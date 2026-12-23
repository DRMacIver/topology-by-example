---
name: "Uniform-height cone over the layered topology over a dense subspace of the absolute of the Cantor set, with the order given by a zigzag of binary trees"
construction:
  operator: uniform-cone
  args: [layered-separated-separable-zigzag-trees]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.UniformCone (TopologyByExample.Layered (TopologyByExample.LayerBases.SmallBase.layer TopologyByExample.LayerBases.CantorAbsolute (TopologyByExample.Hanging TopologyByExample.Fence TopologyByExample.BinaryTree)))"
  module: TopologyByExample.Spaces.LayeredValues
forms:
  subject: "the uniform-height cone over the layered topology over a dense subspace of the absolute of the Cantor set, with the order given by a zigzag of binary trees"
---
## Definition

Let $X$ be the [layered topology over a dense subspace of the absolute of the Cantor set, with the order given by a zigzag of binary trees](../layered-separated-separable-zigzag-trees/index.md). The space is the [uniform-height cone](../../operators/uniform-cone.md) $C_u(X)$ over $X$.

## Description

The cone is [path connected](../../theorems/uniform-cone-path-connected.md), whereas $X$ is [totally separated](../../families/layered-topologies/values/totally-separated.md). Continuous functions separate the points of the cone, because [the same is true of $X$](../../families/layered-topologies/values/functionally-hausdorff.md), so the cone is [functionally Hausdorff](../../theorems/uniform-cone-functionally-hausdorff.md). It is also [semiregular](../../theorems/uniform-cone-semiregular.md) but [not regular](../../theorems/uniform-cone-regular-reflection.md), like $X$, which is [semiregular](../../families/layered-topologies/values/semiregular.md) but [not regular](../../families/layered-topologies/values/regular.md).

The space $X$ is [pseudocompact](../../families/layered-topologies/values/pseudocompact.md) and [countably paracompact](../../families/layered-topologies/values/countably-paracompact.md), but it is neither [countably compact](../../families/layered-topologies/values/not-countably-compact.md) nor [metacompact](../../families/layered-topologies/values/metacompact.md). All of this passes to the cone, which is [pseudocompact](../../theorems/uniform-cone-pseudocompact.md) and [countably paracompact](../../theorems/uniform-cone-countably-paracompact.md) but neither [countably compact](../../theorems/uniform-cone-countably-compact.md) nor [metacompact](../../theorems/uniform-cone-metacompact.md). Finally, $X$ is [separable](../../families/layered-topologies/values/separable.md) and [a countable union of nowhere dense sets](../../families/layered-topologies/values/meagre.md), and so the cone is [separable](../../theorems/uniform-cone-separable.md) and [a countable union of nowhere dense sets](../../theorems/uniform-cone-second-category.md).
