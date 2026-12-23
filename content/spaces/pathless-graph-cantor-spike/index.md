---
name: Graph with pathless edges over the Cantor spike space
construction:
  operator: pathless-graph
  args: [cantor-spike]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PathlessGraph.onDense TopologyByExample.CantorSpike"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with pathless edges over the Cantor spike space
---
## Definition

Let $X$ be the [Cantor spike space](../cantor-spike/index.md). The space is the [graph with pathless edges](../../operators/pathless-graph.md) $P_G(X)$.

## Description

The space $X$ is [totally separated](../cantor-spike/totally-separated.md) and hence [functionally Hausdorff](../../theorems/totally-separated-implies-functionally-hausdorff.md). It is [second countable](../cantor-spike/second-countable.md) and [semiregular](../cantor-spike/semiregular.md), but it is not [regular](../cantor-spike/regular.md) and not [countably metacompact](../cantor-spike/countably-metacompact.md). So $P_G(X)$ is [functionally Hausdorff](../../theorems/pathless-graph-hausdorff-separation.md), [second countable](../../theorems/pathless-graph-second-countable.md) and [semiregular](../../theorems/pathless-graph-regularity.md), but not [regular](../../theorems/pathless-graph-regularity.md) or [countably metacompact](../../theorems/pathless-graph-refinements.md).

The space $P_G(X)$ is [connected and locally connected](../../theorems/pathless-graph-connected.md). It is [not pseudocompact](../../theorems/pathless-graph-unbounded-functions.md).
