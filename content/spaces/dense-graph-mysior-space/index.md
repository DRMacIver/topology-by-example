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

The space $X$ is [$T_1$](../mysior-space/t1.md) and [regular](../mysior-space/regular.md), but it is not [completely regular](../mysior-space/completely-regular.md). So $G(X)$ is [regular](../../theorems/dense-graph-separation.md), but not [completely regular](../../theorems/dense-graph-regularity.md).

The space $G(X)$ is [connected and locally connected](../../theorems/dense-graph-connected.md). It is [not pseudocompact](../../theorems/dense-graph-unbounded-functions.md).
