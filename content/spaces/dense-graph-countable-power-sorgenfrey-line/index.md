---
name: Graph on a dense set in the countable power of the Sorgenfrey line
construction:
  operator: dense-graph
  args: [countable-power-sorgenfrey-line]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseGraph.onDense (ℕ → TopologyByExample.SorgenfreyLine)"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph on a dense set in the countable power of the Sorgenfrey line
---
## Definition

Let $X$ be the [countable power of the Sorgenfrey line](../countable-power-sorgenfrey-line/index.md). The space is the [graph on a dense set](../../operators/dense-graph.md) $G(X)$.

## Description

The space $X$ is [completely regular](../../properties/completely-regular.md), but not [countably paracompact](../countable-power-sorgenfrey-line/countably-paracompact.md). The same holds for $G(X)$, by the results on [regularity](../../theorems/dense-graph-regularity.md) and [refinements](../../theorems/dense-graph-refinements.md) in such graphs. The space $G(X)$ is [connected and locally connected](../../theorems/dense-graph-connected.md). It is [not pseudocompact](../../theorems/dense-graph-unbounded-functions.md).
