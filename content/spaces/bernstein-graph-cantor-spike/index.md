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

The space $X$ is [totally separated](../cantor-spike/totally-separated.md) and hence [functionally Hausdorff](../../theorems/totally-separated-implies-functionally-hausdorff.md). It is [second countable](../cantor-spike/second-countable.md) and [semiregular](../cantor-spike/semiregular.md), but it is not [regular](../cantor-spike/regular.md) and not [countably metacompact](../cantor-spike/countably-metacompact.md). So $G_B(X)$ is [functionally Hausdorff](../../theorems/bernstein-graph-hausdorff-separation.md), [second countable](../../theorems/bernstein-graph-countable-base.md) and [semiregular](../../theorems/bernstein-graph-regularity.md), but not [regular](../../theorems/bernstein-graph-regularity.md) or [countably metacompact](../../theorems/bernstein-graph-refinements.md).

The space $G_B(X)$ is [connected and locally connected](../../theorems/bernstein-graph-connected.md). It is [not pseudocompact](../../theorems/bernstein-graph-unbounded-functions.md).
