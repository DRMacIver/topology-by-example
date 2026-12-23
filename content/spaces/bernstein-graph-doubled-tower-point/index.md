---
name: Graph with Bernstein edges over the space of two compact Franklin–Rajagopalan spaces glued along the indices
construction:
  operator: bernstein-graph
  args: [doubled-tower-point]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseBernsteinGraph.onDense TopologyByExample.DoubledTowerPoint"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with Bernstein edges over the space of two compact Franklin–Rajagopalan spaces glued along the indices
---
## Definition

Let $X$ be the space of [two compact Franklin–Rajagopalan spaces glued along the indices](../doubled-tower-point/index.md). The space is the [graph with Bernstein edges](../../operators/bernstein-graph.md) $G_B(X)$.

## Description

The space $X$ is [Hausdorff](../doubled-tower-point/t2.md) and [semiregular](../doubled-tower-point/semiregular.md), but it is not [Urysohn](../doubled-tower-point/urysohn.md). So $G_B(X)$ is [Hausdorff](../../theorems/bernstein-graph-hausdorff-separation.md) and [semiregular](../../theorems/bernstein-graph-regularity.md), but not [Urysohn](../../theorems/bernstein-graph-hausdorff-separation.md).

The space $G_B(X)$ is [connected and locally connected](../../theorems/bernstein-graph-connected.md). It is [not pseudocompact](../../theorems/bernstein-graph-unbounded-functions.md).
