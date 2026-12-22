---
name: Graph on a dense set in the countable power of the Sorgenfrey line
construction:
  operator: dense-graph
  args: [countable-power-sorgenfrey-line]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseGraph.onDense (ℕ → TopologyByExample.SorgenfreyLine)"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph on a dense set in the countable power of the Sorgenfrey line
---
## Definition

Let $X$ be the [countable power of the Sorgenfrey line](../countable-power-sorgenfrey-line/index.md). The space is the [graph on a dense set](../../operators/dense-graph.md) $G(X)$.

## Description

The space $X$ is [zero-dimensional](../../theorems/countable-power-zero-dimensional.md), because the [Sorgenfrey line is](../sorgenfrey-line/zero-dimensional.md). So it is [completely regular](../../theorems/zero-dimensional-implies-completely-regular.md). It is also [Hausdorff](../../theorems/countable-power-t2.md), but it is [not countably paracompact](../countable-power-sorgenfrey-line/countably-paracompact.md). So $G(X)$ is [completely regular](../../theorems/dense-graph-regularity.md), but not [countably paracompact](../../theorems/dense-graph-refinements.md).

The space $G(X)$ is [connected and locally connected](../../theorems/dense-graph-connected.md). It is [not pseudocompact](../../theorems/dense-graph-unbounded-functions.md).
