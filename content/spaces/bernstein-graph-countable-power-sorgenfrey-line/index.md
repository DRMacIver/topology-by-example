---
name: Graph with Bernstein edges over the countable power of the Sorgenfrey line
construction:
  operator: bernstein-graph
  args: [countable-power-sorgenfrey-line]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseBernsteinGraph.onDense (ℕ → TopologyByExample.SorgenfreyLine)"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with Bernstein edges over the countable power of the Sorgenfrey line
---
## Definition

Let $X$ be the [countable power of the Sorgenfrey line](../countable-power-sorgenfrey-line/index.md). The space is the [graph with Bernstein edges](../../operators/bernstein-graph.md) $G_B(X)$.

## Description

The space $X$ is [zero-dimensional](../../theorems/countable-power-zero-dimensional.md), because the [Sorgenfrey line is](../sorgenfrey-line/zero-dimensional.md). So it is [completely regular](../../theorems/zero-dimensional-implies-completely-regular.md). It is also [Hausdorff](../../theorems/countable-power-t2.md), but it is [not countably paracompact](../countable-power-sorgenfrey-line/countably-paracompact.md). So $G_B(X)$ is [completely regular](../../theorems/bernstein-graph-regularity.md), but not [countably paracompact](../../theorems/bernstein-graph-refinements.md).

The space $G_B(X)$ is [connected and locally connected](../../theorems/bernstein-graph-connected.md). It is [not pseudocompact](../../theorems/bernstein-graph-unbounded-functions.md).
