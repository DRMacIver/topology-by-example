---
name: Graph on a dense set in the space of branches and limits with isolated points
construction:
  operator: dense-graph
  args: [branch-limit-space-with-isolated-points]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseGraph.onDense TopologyByExample.BranchLimits.SumSpace"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph on a dense set in the space of branches and limits with isolated points
---
## Definition

Let $X$ be the [space of branches and limits with isolated points](../branch-limit-space-with-isolated-points/index.md). The space is the [graph on a dense set](../../operators/dense-graph.md) $G(X)$.

## Description

The space $X$ is [completely regular](../../properties/completely-regular.md), but not [countably metacompact](../branch-limit-space-with-isolated-points/countably-metacompact.md). The same holds for $G(X)$, by the results on [regularity](../../theorems/dense-graph-regularity.md) and [refinements](../../theorems/dense-graph-refinements.md) in such graphs. The space $G(X)$ is [connected and locally connected](../../theorems/dense-graph-connected.md). It is [not pseudocompact](../../theorems/dense-graph-unbounded-functions.md).
