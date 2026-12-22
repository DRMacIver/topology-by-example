---
name: Graph with pathless edges over Mysior's space
construction:
  operator: pathless-graph
  args: [mysior-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PathlessGraph.onDense TopologyByExample.Mysior"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with pathless edges over Mysior's space
---
## Definition

Let $X$ be [Mysior's space](../mysior-space/index.md). The space is the [graph with pathless edges](../../operators/pathless-graph.md) $P_G(X)$.

## Description

The space $X$ is [$T_1$](../mysior-space/t1.md) and [regular](../mysior-space/regular.md), but it is not [completely regular](../mysior-space/completely-regular.md). So $P_G(X)$ is [regular](../../theorems/pathless-graph-separation.md), but not [completely regular](../../theorems/pathless-graph-regularity.md).

The space $P_G(X)$ is [connected and locally connected](../../theorems/pathless-graph-connected.md). It is [not pseudocompact](../../theorems/pathless-graph-unbounded-functions.md).
