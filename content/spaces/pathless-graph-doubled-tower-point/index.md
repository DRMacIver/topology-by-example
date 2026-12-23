---
name: Graph with pathless edges over the space of two compact Franklin–Rajagopalan spaces glued along the indices
construction:
  operator: pathless-graph
  args: [doubled-tower-point]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PathlessGraph.onDense TopologyByExample.DoubledTowerPoint"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with pathless edges over the space of two compact Franklin–Rajagopalan spaces glued along the indices
---
## Definition

Let $X$ be the space of [two compact Franklin–Rajagopalan spaces glued along the indices](../doubled-tower-point/index.md). The space is the [graph with pathless edges](../../operators/pathless-graph.md) $P_G(X)$.

## Description

The space $X$ is [Hausdorff](../doubled-tower-point/t2.md) and [semiregular](../doubled-tower-point/semiregular.md), but it is not [Urysohn](../doubled-tower-point/urysohn.md). So $P_G(X)$ is [Hausdorff](../../theorems/pathless-graph-hausdorff-separation.md) and [semiregular](../../theorems/pathless-graph-regularity.md), but not [Urysohn](../../theorems/pathless-graph-hausdorff-separation.md).

The space $P_G(X)$ is [connected and locally connected](../../theorems/pathless-graph-connected.md). It is [not pseudocompact](../../theorems/pathless-graph-unbounded-functions.md).
