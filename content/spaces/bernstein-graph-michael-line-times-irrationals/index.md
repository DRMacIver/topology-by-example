---
name: Graph with Bernstein edges over the Michael line times the irrationals
construction:
  operator: bernstein-graph
  args: [michael-line-times-irrationals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseBernsteinGraph.onDense (TopologyByExample.MichaelLine × (ℕ → ℕ))"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with Bernstein edges over the Michael line times the irrationals
---
## Definition

Let $X$ be the product of the [Michael line and the irrationals](../michael-line-times-irrationals/index.md). The space is the [graph with Bernstein edges](../../operators/bernstein-graph.md) $G_B(X)$.

## Description

The space $X$ is [metacompact](../michael-line-times-irrationals/metacompact.md), but not [normal](../michael-line-times-irrationals/normal.md) or [countably paracompact](../michael-line-times-irrationals/countably-paracompact.md). The same holds for $G_B(X)$, by the results on [refinements](../../theorems/bernstein-graph-refinements.md) and [normality](../../theorems/bernstein-graph-normal.md) in such graphs. The space $G_B(X)$ is [connected and locally connected](../../theorems/bernstein-graph-connected.md). It is [not pseudocompact](../../theorems/bernstein-graph-unbounded-functions.md).
