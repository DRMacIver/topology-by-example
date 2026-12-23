---
name: Graph with pathless edges over the product of the Franklin–Rajagopalan space with its one-point compactification
construction:
  operator: pathless-graph
  args: [franklin-rajagopalan-plank]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PathlessGraph.onDense (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with pathless edges over the product of the Franklin–Rajagopalan space with its one-point compactification
---
## Definition

Let $X$ be the [product of the Franklin–Rajagopalan space with its one-point compactification](../franklin-rajagopalan-plank/index.md). The space is the [graph with pathless edges](../../operators/pathless-graph.md) $P_G(X)$.

## Description

The space $X$ is [zero-dimensional](../franklin-rajagopalan-plank/zero-dimensional.md) and hence [completely regular](../../theorems/zero-dimensional-implies-completely-regular.md). It is [Hausdorff](../franklin-rajagopalan-plank/t2.md), but it is not [normal](../franklin-rajagopalan-plank/normal.md). So $P_G(X)$ is [Hausdorff](../../theorems/pathless-graph-hausdorff-separation.md) and [completely regular](../../theorems/pathless-graph-regularity.md), but not [normal](../../theorems/pathless-graph-normality.md).

The space $P_G(X)$ is [connected and locally connected](../../theorems/pathless-graph-connected.md). It is [not pseudocompact](../../theorems/pathless-graph-unbounded-functions.md).
