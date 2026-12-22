---
name: Graph with Bernstein edges over the product of the Michael line and the irrationals
construction:
  operator: bernstein-graph
  args: [michael-line-times-irrationals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseBernsteinGraph.onDense (TopologyByExample.MichaelLine × (ℕ → ℕ))"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with Bernstein edges over the product of the Michael line and the irrationals
---
## Definition

Let $X$ be the product of the [Michael line and the irrationals](../michael-line-times-irrationals/index.md). The space is the [graph with Bernstein edges](../../operators/bernstein-graph.md) $G_B(X)$.

## Description

The [Michael line](../michael-line/index.md) is [totally separated](../michael-line/totally-separated.md) and hence Hausdorff. So the space $X$ is [Hausdorff](../../theorems/product-t2.md) and [metacompact](../michael-line-times-irrationals/metacompact.md), but it is not [normal](../michael-line-times-irrationals/normal.md) and not [countably paracompact](../michael-line-times-irrationals/countably-paracompact.md). So $G_B(X)$ is [Hausdorff](../../theorems/bernstein-graph-hausdorff-separation.md) and [metacompact](../../theorems/bernstein-graph-refinements.md), but not [normal](../../theorems/bernstein-graph-normality.md) or [countably paracompact](../../theorems/bernstein-graph-refinements.md).

The space $G_B(X)$ is [connected and locally connected](../../theorems/bernstein-graph-connected.md). It is [not pseudocompact](../../theorems/bernstein-graph-unbounded-functions.md).
