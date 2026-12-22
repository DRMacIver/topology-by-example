---
name: Graph with Bernstein edges over the space of branches and limits with isolated points
construction:
  operator: bernstein-graph
  args: [branch-limit-space-with-isolated-points]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseBernsteinGraph.onDense TopologyByExample.BranchLimits.SumSpace"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with Bernstein edges over the space of branches and limits with isolated points
---
## Definition

Let $X$ be the [space of branches and limits with isolated points](../branch-limit-space-with-isolated-points/index.md). The space is the [graph with Bernstein edges](../../operators/bernstein-graph.md) $G_B(X)$.

## Description

The space $X$ is [completely regular](../../properties/completely-regular.md), but not [countably metacompact](../branch-limit-space-with-isolated-points/countably-metacompact.md). The same holds for $G_B(X)$, by the results on [regularity](../../theorems/bernstein-graph-regularity.md) and [refinements](../../theorems/bernstein-graph-refinements.md) in such graphs. The space $G_B(X)$ is [connected and locally connected](../../theorems/bernstein-graph-connected.md). It is [not pseudocompact](../../theorems/bernstein-graph-unbounded-functions.md).
