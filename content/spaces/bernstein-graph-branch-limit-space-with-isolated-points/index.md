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

The space $X$ is [zero-dimensional](../branch-limit-space-with-isolated-points/zero-dimensional.md) and hence [completely regular](../../theorems/zero-dimensional-implies-completely-regular.md). It is [Hausdorff](../branch-limit-space-with-isolated-points/t2.md) and [first countable](../branch-limit-space-with-isolated-points/first-countable.md), but it is not [countably metacompact](../branch-limit-space-with-isolated-points/countably-metacompact.md). So $G_B(X)$ is [Hausdorff](../../theorems/bernstein-graph-hausdorff-separation.md), [completely regular](../../theorems/bernstein-graph-regularity.md) and [first countable](../../theorems/bernstein-graph-sequences.md), but not [countably metacompact](../../theorems/bernstein-graph-refinements.md).

The space $G_B(X)$ is [connected and locally connected](../../theorems/bernstein-graph-connected.md). It is [not pseudocompact](../../theorems/bernstein-graph-unbounded-functions.md).
