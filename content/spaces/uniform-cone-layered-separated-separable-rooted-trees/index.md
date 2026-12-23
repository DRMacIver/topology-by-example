---
name: "Uniform-height cone over the layered topology over a dense subspace of the absolute of the Cantor set, with the order given by a bottom element with two binary trees above it"
construction:
  operator: uniform-cone
  args: [layered-separated-separable-rooted-trees]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.UniformCone (TopologyByExample.Layered (TopologyByExample.LayerBases.SmallBase.layer TopologyByExample.LayerBases.CantorAbsolute (TopologyByExample.Hanging TopologyByExample.Fork TopologyByExample.BinaryTree)))"
  module: TopologyByExample.Spaces.LayeredValues
forms:
  subject: "the uniform-height cone over the layered topology over a dense subspace of the absolute of the Cantor set, with the order given by a bottom element with two binary trees above it"
---
## Definition

Let $X$ be the [layered topology over a dense subspace of the absolute of the Cantor set, with the order given by a bottom element with two binary trees above it](../layered-separated-separable-rooted-trees/index.md). The space is the [uniform-height cone](../../operators/uniform-cone.md) $C_u(X)$ over $X$.

## Description

The cone is [path connected](../../theorems/uniform-cone-path-connected.md), whereas $X$ is [totally separated](../../families/layered-topologies/values/totally-separated.md). It is [countably compact](../../theorems/uniform-cone-countably-compact.md), since [$X$ is](../../families/layered-topologies/values/countably-compact.md), but it is [not metacompact](../../theorems/uniform-cone-metacompact.md), since [$X$ is not](../../families/layered-topologies/values/metacompact.md). Continuous functions separate the points of [$X$](../../families/layered-topologies/values/functionally-hausdorff.md), and therefore those of [the cone](../../theorems/uniform-cone-functionally-hausdorff.md). So a countably compact functionally Hausdorff space can be path connected and [not regular](../../theorems/uniform-cone-regular-reflection.md); the failure of regularity comes from [that of $X$](../../families/layered-topologies/values/regular.md).

The space $X$ is [separable](../../families/layered-topologies/values/separable.md) but [not countably tight](../../families/layered-topologies/values/countable-tightness.md), and the cone is likewise [separable](../../theorems/uniform-cone-separable.md) and [not countably tight](../../theorems/uniform-cone-countable-tightness-reflection.md). Since $X$ is [a countable union of nowhere dense sets](../../families/layered-topologies/values/meagre.md), so is [the cone](../../theorems/uniform-cone-second-category.md).
