---
name: Graph on a dense set in the Arens square
construction:
  operator: dense-graph
  args: [arens-square]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseGraph.onDense TopologyByExample.ArensSquare"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph on a dense set in the Arens square
---
## Definition

Let $X$ be the [Arens square](../arens-square/index.md). The space is the [graph on a dense set](../../operators/dense-graph.md) $G(X)$.

## Description

The space $X$ is [Hausdorff](../arens-square/t2.md) and [second countable](../arens-square/second-countable.md), but it is not [Urysohn](../arens-square/urysohn.md). So $G(X)$ is [Hausdorff](../../theorems/dense-graph-hausdorff-separation.md) and [second countable](../../theorems/dense-graph-countable-base.md), but not [Urysohn](../../theorems/dense-graph-hausdorff-separation.md).

The space $G(X)$ is [connected and locally connected](../../theorems/dense-graph-connected.md). It is [not pseudocompact](../../theorems/dense-graph-unbounded-functions.md).
