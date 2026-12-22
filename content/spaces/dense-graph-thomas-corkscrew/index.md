---
name: Graph on a dense set in the Thomas corkscrew
construction:
  operator: dense-graph
  args: [thomas-corkscrew]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseGraph.onDense TopologyByExample.ThomasCorkscrew.Space"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph on a dense set in the Thomas corkscrew
---
## Definition

Let $X$ be the [Thomas corkscrew](../thomas-corkscrew/index.md). The space is the [graph on a dense set](../../operators/dense-graph.md) $G(X)$.

## Description

The space $X$ is [regular](../thomas-corkscrew/regular.md) and [metacompact](../thomas-corkscrew/metacompact.md), but not [functionally Hausdorff](../thomas-corkscrew/functionally-hausdorff.md) or [countably paracompact](../thomas-corkscrew/countably-paracompact.md). The same holds for $G(X)$, by the results on [separation](../../theorems/dense-graph-separation.md), [refinements](../../theorems/dense-graph-refinements.md) and [separation of points](../../theorems/dense-graph-hausdorff-separation.md) in such graphs. The space $G(X)$ is [connected and locally connected](../../theorems/dense-graph-connected.md). It is [not pseudocompact](../../theorems/dense-graph-unbounded-functions.md).
