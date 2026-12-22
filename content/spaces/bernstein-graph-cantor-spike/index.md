---
name: Graph with Bernstein edges over the Cantor spike space
construction:
  operator: bernstein-graph
  args: [cantor-spike]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseBernsteinGraph.onDense TopologyByExample.CantorSpike"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with Bernstein edges over the Cantor spike space
---
## Definition

Let $X$ be the [Cantor spike space](../cantor-spike/index.md). The space is the [graph with Bernstein edges](../../operators/bernstein-graph.md) $G_B(X)$.

## Description

The space $X$ is [second countable](../cantor-spike/second-countable.md), [functionally Hausdorff](../../properties/functionally-hausdorff.md) and [semiregular](../cantor-spike/semiregular.md), but not [regular](../cantor-spike/regular.md) or [countably metacompact](../cantor-spike/countably-metacompact.md). The same holds for $G_B(X)$, by the results on [countable bases](../../theorems/bernstein-graph-countable-base.md), [separation of points](../../theorems/bernstein-graph-hausdorff-separation.md), [regularity](../../theorems/bernstein-graph-regularity.md) and [refinements](../../theorems/bernstein-graph-refinements.md) in such graphs. The space $G_B(X)$ is [connected and locally connected](../../theorems/bernstein-graph-connected.md). It is [not pseudocompact](../../theorems/bernstein-graph-unbounded-functions.md).
