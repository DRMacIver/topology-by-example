---
name: "Uniform-height cone over the graph with pathless edges over the layered topology over a dense subspace of the absolute of the Cantor set, with the order given by a bottom element with two binary trees above it"
construction:
  operator: uniform-cone
  args: [pathless-graph-layered-separated-separable-rooted-trees]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.UniformCone (TopologyByExample.PathlessGraph.onDense (TopologyByExample.Layered (TopologyByExample.LayerBases.SmallBase.layer TopologyByExample.LayerBases.CantorAbsolute (TopologyByExample.Hanging TopologyByExample.Fork TopologyByExample.BinaryTree))))"
  module: TopologyByExample.Theorems.PathlessGraph
forms:
  subject: "the uniform-height cone over the graph with pathless edges over the layered topology over a dense subspace of the absolute of the Cantor set, with the order given by a bottom element with two binary trees above it"
---
## Definition

Let $X$ be the [layered topology over a dense subspace of the absolute of the Cantor set, with the order given by a bottom element with two binary trees above it](../layered-separated-separable-rooted-trees/index.md), and let $P_G(X)$ be the [graph with pathless edges over $X$](../pathless-graph-layered-separated-separable-rooted-trees/index.md). The space is the [uniform-height cone](../../operators/uniform-cone.md) $C_u(P_G(X))$ over $P_G(X)$.

## Description

The graph $P_G(X)$ is [connected](../../theorems/pathless-graph-connected.md), but every path in it is [constant](../../theorems/pathless-graph-paths.md). The cone over it is [path connected](../../theorems/uniform-cone-path-connected.md), and it is [functionally Hausdorff](../../theorems/uniform-cone-functionally-hausdorff.md), because [the graph is](../../theorems/pathless-graph-hausdorff-separation.md).

The graph is [countably paracompact](../../theorems/pathless-graph-refinements.md), but it is neither [metacompact](../../theorems/pathless-graph-refinements.md) nor [pseudocompact](../../theorems/pathless-graph-unbounded-functions.md) nor [regular](../../theorems/pathless-graph-regularity.md). The same holds for the cone: it is [countably paracompact](../../theorems/uniform-cone-countably-paracompact.md), but neither [metacompact](../../theorems/uniform-cone-metacompact.md) nor [pseudocompact](../../theorems/uniform-cone-pseudocompact.md) nor [regular](../../theorems/uniform-cone-regular-reflection.md). Similarly, the graph is [separable](../../theorems/pathless-graph-covering.md) but [not countably tight](../../theorems/pathless-graph-sequences.md), and so the cone is [separable](../../theorems/uniform-cone-separable.md) but [not countably tight](../../theorems/uniform-cone-countable-tightness-reflection.md).
