---
name: Graph on a dense set in the product of the Michael line and the irrationals
construction:
  operator: dense-graph
  args: [michael-line-times-irrationals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseGraph.onDense (TopologyByExample.MichaelLine × (ℕ → ℕ))"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph on a dense set in the product of the Michael line and the irrationals
---
## Definition

Let $X$ be the product of the [Michael line and the irrationals](../michael-line-times-irrationals/index.md). The space is the [graph on a dense set](../../operators/dense-graph.md) $G(X)$.

## Description

The [Michael line](../michael-line/index.md) is [totally separated](../michael-line/totally-separated.md) and hence Hausdorff. So the space $X$ is [Hausdorff](../../theorems/product-t2.md) and [metacompact](../michael-line-times-irrationals/metacompact.md), but it is not [normal](../michael-line-times-irrationals/normal.md) and not [countably paracompact](../michael-line-times-irrationals/countably-paracompact.md). So $G(X)$ is [Hausdorff](../../theorems/dense-graph-hausdorff-separation.md) and [metacompact](../../theorems/dense-graph-refinements.md), but not [normal](../../theorems/dense-graph-normal.md) or [countably paracompact](../../theorems/dense-graph-refinements.md).

The space $G(X)$ is [connected and locally connected](../../theorems/dense-graph-connected.md). It is [not pseudocompact](../../theorems/dense-graph-unbounded-functions.md).
