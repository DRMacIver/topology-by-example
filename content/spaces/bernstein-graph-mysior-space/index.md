---
name: Graph with Bernstein edges over Mysior's space
construction:
  operator: bernstein-graph
  args: [mysior-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseBernsteinGraph.onDense TopologyByExample.Mysior"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with Bernstein edges over Mysior's space
---
## Definition

Let $X$ be [Mysior's space](../mysior-space/index.md). The space is the [graph with Bernstein edges](../../operators/bernstein-graph.md) $G_B(X)$.

## Description

The space $X$ is [$T_1$](../mysior-space/t1.md) and [regular](../mysior-space/regular.md), but it is not [completely regular](../mysior-space/completely-regular.md). So $G_B(X)$ is [regular](../../theorems/bernstein-graph-separation.md), but not [completely regular](../../theorems/bernstein-graph-regularity.md).

The space $G_B(X)$ is [connected and locally connected](../../theorems/bernstein-graph-connected.md). It is [not pseudocompact](../../theorems/bernstein-graph-unbounded-functions.md).
