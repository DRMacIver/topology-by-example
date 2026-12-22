---
name: Graph on a dense set in the product of the Franklin–Rajagopalan space with its one-point compactification
construction:
  operator: dense-graph
  args: [franklin-rajagopalan-plank]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseGraph.onDense (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph on a dense set in the product of the Franklin–Rajagopalan space with its one-point compactification
---
## Definition

Let $X$ be the [product of the Franklin–Rajagopalan space with its one-point compactification](../franklin-rajagopalan-plank/index.md). The space is the [graph on a dense set](../../operators/dense-graph.md) $G(X)$.

## Description

The space $X$ is [zero-dimensional](../franklin-rajagopalan-plank/zero-dimensional.md) and hence [completely regular](../../theorems/zero-dimensional-implies-completely-regular.md). It is [Hausdorff](../franklin-rajagopalan-plank/t2.md), but it is not [normal](../franklin-rajagopalan-plank/normal.md). So $G(X)$ is [Hausdorff](../../theorems/dense-graph-hausdorff-separation.md) and [completely regular](../../theorems/dense-graph-regularity.md), but not [normal](../../theorems/dense-graph-normal.md).

The space $G(X)$ is [connected and locally connected](../../theorems/dense-graph-connected.md). It is [not pseudocompact](../../theorems/dense-graph-unbounded-functions.md).
