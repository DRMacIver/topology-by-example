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

The space $X$ is [$T_0$](../../theorems/scattered-implies-t0.md), as it is [scattered](../thomas-corkscrew/scattered.md), and [regular](../thomas-corkscrew/regular.md), and hence $T_1$. It is [metacompact](../thomas-corkscrew/metacompact.md), but it is not [functionally Hausdorff](../thomas-corkscrew/functionally-hausdorff.md) and not [countably paracompact](../thomas-corkscrew/countably-paracompact.md). So $G(X)$ is [regular](../../theorems/dense-graph-separation.md) and [metacompact](../../theorems/dense-graph-refinements.md), but not [functionally Hausdorff](../../theorems/dense-graph-hausdorff-separation.md) or [countably paracompact](../../theorems/dense-graph-refinements.md).

The space $G(X)$ is [connected and locally connected](../../theorems/dense-graph-connected.md). It is [not pseudocompact](../../theorems/dense-graph-unbounded-functions.md).
