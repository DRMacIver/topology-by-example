---
name: Graph on a dense set in the Cantor spike space
construction:
  operator: dense-graph
  args: [cantor-spike]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseGraph.onDense TopologyByExample.CantorSpike"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph on a dense set in the Cantor spike space
---
## Definition

Let $X$ be the [Cantor spike space](../cantor-spike/index.md). The space is the [graph on a dense set](../../operators/dense-graph.md) $G(X)$.

## Description

The space $X$ is [second countable](../cantor-spike/second-countable.md), [functionally Hausdorff](../../properties/functionally-hausdorff.md) and [semiregular](../cantor-spike/semiregular.md), but not [regular](../cantor-spike/regular.md) or [countably metacompact](../cantor-spike/countably-metacompact.md). The same holds for $G(X)$, by the results on [countable bases](../../theorems/dense-graph-countable-base.md), [separation of points](../../theorems/dense-graph-hausdorff-separation.md), [regularity](../../theorems/dense-graph-regularity.md) and [refinements](../../theorems/dense-graph-refinements.md) in such graphs. The space $G(X)$ is [connected and locally connected](../../theorems/dense-graph-connected.md). It is [not pseudocompact](../../theorems/dense-graph-unbounded-functions.md).
