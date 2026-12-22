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

The space $X$ is [zero-dimensional](../branch-limit-space-with-isolated-points/zero-dimensional.md) and hence [completely regular](../../theorems/zero-dimensional-implies-completely-regular.md). It is [Hausdorff](../branch-limit-space-with-isolated-points/t2.md) and [first countable](../branch-limit-space-with-isolated-points/first-countable.md), but it is not [countably metacompact](../branch-limit-space-with-isolated-points/countably-metacompact.md). So $G(X)$ is [Hausdorff](../../theorems/dense-graph-hausdorff-separation.md), [completely regular](../../theorems/dense-graph-regularity.md) and [first countable](../../theorems/dense-graph-sequences.md), but not [countably metacompact](../../theorems/dense-graph-refinements.md).

The space $G(X)$ is [connected and locally connected](../../theorems/dense-graph-connected.md). It is [not pseudocompact](../../theorems/dense-graph-unbounded-functions.md).
