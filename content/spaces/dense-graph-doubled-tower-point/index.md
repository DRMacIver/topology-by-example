---
name: Graph on a dense set in the space of two compact Franklin–Rajagopalan spaces glued along the indices
construction:
  operator: dense-graph
  args: [doubled-tower-point]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseGraph.onDense TopologyByExample.DoubledTowerPoint"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph on a dense set in the space of two compact Franklin–Rajagopalan spaces glued along the indices
---
## Definition

Let $X$ be the space of [two compact Franklin–Rajagopalan spaces glued along the indices](../doubled-tower-point/index.md). The space is the [graph on a dense set](../../operators/dense-graph.md) $G(X)$.

## Description

The space $X$ is [Hausdorff](../doubled-tower-point/t2.md) and [semiregular](../doubled-tower-point/semiregular.md), but it is not [Urysohn](../doubled-tower-point/urysohn.md). So $G(X)$ is [Hausdorff](../../theorems/dense-graph-hausdorff-separation.md) and [semiregular](../../theorems/dense-graph-regularity.md), but not [Urysohn](../../theorems/dense-graph-hausdorff-separation.md).

The space $G(X)$ is [connected and locally connected](../../theorems/dense-graph-connected.md). It is [not pseudocompact](../../theorems/dense-graph-unbounded-functions.md).
