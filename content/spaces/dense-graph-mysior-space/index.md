---
name: Graph on a dense set in Mysior's space
construction:
  operator: dense-graph
  args: [mysior-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseGraph.onDense TopologyByExample.Mysior"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph on a dense set in Mysior's space
---
## Definition

Let $X$ be [Mysior's space](../mysior-space/index.md). The space is the [graph on a dense set](../../operators/dense-graph.md) $G(X)$.

## Description

The space $X$ is [regular](../mysior-space/regular.md), but not [completely regular](../mysior-space/completely-regular.md). The same holds for $G(X)$, by the results on [separation](../../theorems/dense-graph-separation.md) and [regularity](../../theorems/dense-graph-regularity.md) in such graphs. The space $G(X)$ is [connected and locally connected](../../theorems/dense-graph-connected.md). It is [not pseudocompact](../../theorems/dense-graph-unbounded-functions.md).
