---
name: Graph with pathless edges over the Thomas corkscrew
construction:
  operator: pathless-graph
  args: [thomas-corkscrew]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PathlessGraph.onDense TopologyByExample.ThomasCorkscrew.Space"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with pathless edges over the Thomas corkscrew
---
## Definition

Let $X$ be the [Thomas corkscrew](../thomas-corkscrew/index.md). The space is the [graph with pathless edges](../../operators/pathless-graph.md) $P_G(X)$.

## Description

The space $X$ is [$T_0$](../../theorems/scattered-implies-t0.md), as it is [scattered](../thomas-corkscrew/scattered.md), and [regular](../thomas-corkscrew/regular.md), and hence $T_1$. It is [metacompact](../thomas-corkscrew/metacompact.md), but it is not [functionally Hausdorff](../thomas-corkscrew/functionally-hausdorff.md) and not [countably paracompact](../thomas-corkscrew/countably-paracompact.md). So $P_G(X)$ is [regular](../../theorems/pathless-graph-separation.md) and [metacompact](../../theorems/pathless-graph-refinements.md), but not [functionally Hausdorff](../../theorems/pathless-graph-hausdorff-separation.md) or [countably paracompact](../../theorems/pathless-graph-refinements.md).

The space $P_G(X)$ is [connected and locally connected](../../theorems/pathless-graph-connected.md). It is [not pseudocompact](../../theorems/pathless-graph-unbounded-functions.md).
