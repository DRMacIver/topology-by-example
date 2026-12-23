---
name: Graph with pathless edges over the space of branches and limits with isolated points
construction:
  operator: pathless-graph
  args: [branch-limit-space-with-isolated-points]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PathlessGraph.onDense TopologyByExample.BranchLimits.SumSpace"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with pathless edges over the space of branches and limits with isolated points
---
## Definition

Let $X$ be the [space of branches and limits with isolated points](../branch-limit-space-with-isolated-points/index.md). The space is the [graph with pathless edges](../../operators/pathless-graph.md) $P_G(X)$.

## Description

The space $X$ is [zero-dimensional](../branch-limit-space-with-isolated-points/zero-dimensional.md) and hence [completely regular](../../theorems/zero-dimensional-implies-completely-regular.md). It is [Hausdorff](../branch-limit-space-with-isolated-points/t2.md) and [first countable](../branch-limit-space-with-isolated-points/first-countable.md), but it is not [countably metacompact](../branch-limit-space-with-isolated-points/countably-metacompact.md). So $P_G(X)$ is [Hausdorff](../../theorems/pathless-graph-hausdorff-separation.md), [completely regular](../../theorems/pathless-graph-regularity.md) and [first countable](../../theorems/pathless-graph-sequences.md), but not [countably metacompact](../../theorems/pathless-graph-refinements.md).

The space $P_G(X)$ is [connected and locally connected](../../theorems/pathless-graph-connected.md). It is [not pseudocompact](../../theorems/pathless-graph-unbounded-functions.md).
