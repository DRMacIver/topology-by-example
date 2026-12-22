---
name: Graph with Bernstein edges over the Thomas corkscrew
construction:
  operator: bernstein-graph
  args: [thomas-corkscrew]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseBernsteinGraph.onDense TopologyByExample.ThomasCorkscrew.Space"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with Bernstein edges over the Thomas corkscrew
---
## Definition

Let $X$ be the [Thomas corkscrew](../thomas-corkscrew/index.md). The space is the [graph with Bernstein edges](../../operators/bernstein-graph.md) $G_B(X)$.

## Description

The space $X$ is [$T_0$](../../theorems/scattered-implies-t0.md), as it is [scattered](../thomas-corkscrew/scattered.md), and [regular](../thomas-corkscrew/regular.md), and hence $T_1$. It is [metacompact](../thomas-corkscrew/metacompact.md), but it is not [functionally Hausdorff](../thomas-corkscrew/functionally-hausdorff.md) and not [countably paracompact](../thomas-corkscrew/countably-paracompact.md). So $G_B(X)$ is [regular](../../theorems/bernstein-graph-separation.md) and [metacompact](../../theorems/bernstein-graph-refinements.md), but not [functionally Hausdorff](../../theorems/bernstein-graph-hausdorff-separation.md) or [countably paracompact](../../theorems/bernstein-graph-refinements.md).

The space $G_B(X)$ is [connected and locally connected](../../theorems/bernstein-graph-connected.md). It is [not pseudocompact](../../theorems/bernstein-graph-unbounded-functions.md).
