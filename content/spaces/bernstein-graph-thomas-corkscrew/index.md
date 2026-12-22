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

The space $X$ is [regular](../thomas-corkscrew/regular.md) and [metacompact](../thomas-corkscrew/metacompact.md), but not [functionally Hausdorff](../thomas-corkscrew/functionally-hausdorff.md) or [countably paracompact](../thomas-corkscrew/countably-paracompact.md). The same holds for $G_B(X)$, by the results on [separation](../../theorems/bernstein-graph-separation.md), [refinements](../../theorems/bernstein-graph-refinements.md) and [separation of points](../../theorems/bernstein-graph-hausdorff-separation.md) in such graphs. The space $G_B(X)$ is [connected and locally connected](../../theorems/bernstein-graph-connected.md). It is [not pseudocompact](../../theorems/bernstein-graph-unbounded-functions.md).
