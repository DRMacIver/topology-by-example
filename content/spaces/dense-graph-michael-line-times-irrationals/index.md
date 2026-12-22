---
name: Graph on a dense set in the Michael line times the irrationals
construction:
  operator: dense-graph
  args: [michael-line-times-irrationals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseGraph.onDense (TopologyByExample.MichaelLine × (ℕ → ℕ))"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph on a dense set in the Michael line times the irrationals
---
## Definition

Let $X$ be the product of the [Michael line and the irrationals](../michael-line-times-irrationals/index.md). The space is the [graph on a dense set](../../operators/dense-graph.md) $G(X)$.

## Description

The space $X$ is [metacompact](../michael-line-times-irrationals/metacompact.md), but not [normal](../michael-line-times-irrationals/normal.md) or [countably paracompact](../michael-line-times-irrationals/countably-paracompact.md). The same holds for $G(X)$, by the results on [refinements](../../theorems/dense-graph-refinements.md) and [normality](../../theorems/dense-graph-normal.md) in such graphs. The space $G(X)$ is [connected and locally connected](../../theorems/dense-graph-connected.md). It is [not pseudocompact](../../theorems/dense-graph-unbounded-functions.md).
