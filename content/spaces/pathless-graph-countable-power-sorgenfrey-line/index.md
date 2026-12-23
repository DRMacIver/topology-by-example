---
name: Graph with pathless edges over the countable power of the Sorgenfrey line
construction:
  operator: pathless-graph
  args: [countable-power-sorgenfrey-line]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PathlessGraph.onDense (ℕ → TopologyByExample.SorgenfreyLine)"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with pathless edges over the countable power of the Sorgenfrey line
---
## Definition

Let $X$ be the [countable power of the Sorgenfrey line](../countable-power-sorgenfrey-line/index.md). The space is the [graph with pathless edges](../../operators/pathless-graph.md) $P_G(X)$.

## Description

The space $X$ is [zero-dimensional](../../theorems/countable-power-zero-dimensional.md), because the [Sorgenfrey line is](../sorgenfrey-line/zero-dimensional.md). So it is [completely regular](../../theorems/zero-dimensional-implies-completely-regular.md). It is also [Hausdorff](../../theorems/countable-power-t2.md), but it is [not countably paracompact](../countable-power-sorgenfrey-line/countably-paracompact.md). So $P_G(X)$ is [completely regular](../../theorems/pathless-graph-regularity.md), but not [countably paracompact](../../theorems/pathless-graph-refinements.md).

The space $P_G(X)$ is [connected and locally connected](../../theorems/pathless-graph-connected.md). It is [not pseudocompact](../../theorems/pathless-graph-unbounded-functions.md).
