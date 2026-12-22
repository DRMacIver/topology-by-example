---
name: Graph with Bernstein edges over the product of the Franklin–Rajagopalan space with its one-point compactification
construction:
  operator: bernstein-graph
  args: [franklin-rajagopalan-plank]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseBernsteinGraph.onDense (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with Bernstein edges over the product of the Franklin–Rajagopalan space with its one-point compactification
---
## Definition

Let $X$ be the [product of the Franklin–Rajagopalan space with its one-point compactification](../franklin-rajagopalan-plank/index.md). The space is the [graph with Bernstein edges](../../operators/bernstein-graph.md) $G_B(X)$.

## Description

The space $X$ is [zero-dimensional](../franklin-rajagopalan-plank/zero-dimensional.md) and hence [completely regular](../../theorems/zero-dimensional-implies-completely-regular.md). It is [Hausdorff](../franklin-rajagopalan-plank/t2.md), but it is not [normal](../franklin-rajagopalan-plank/normal.md). So $G_B(X)$ is [Hausdorff](../../theorems/bernstein-graph-hausdorff-separation.md) and [completely regular](../../theorems/bernstein-graph-regularity.md), but not [normal](../../theorems/bernstein-graph-normality.md).

The space $G_B(X)$ is [connected and locally connected](../../theorems/bernstein-graph-connected.md). It is [not pseudocompact](../../theorems/bernstein-graph-unbounded-functions.md).
