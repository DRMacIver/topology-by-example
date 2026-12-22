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

The space $X$ is [completely regular](../../properties/completely-regular.md), but not [countably paracompact](../countable-power-sorgenfrey-line/countably-paracompact.md). The same holds for $G_B(X)$, by the results on [regularity](../../theorems/bernstein-graph-regularity.md) and [refinements](../../theorems/bernstein-graph-refinements.md) in such graphs. The space $G_B(X)$ is [connected and locally connected](../../theorems/bernstein-graph-connected.md). It is [not pseudocompact](../../theorems/bernstein-graph-unbounded-functions.md).
