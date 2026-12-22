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

The space $X$ is [totally separated](../cantor-spike/totally-separated.md) and hence [functionally Hausdorff](../../theorems/totally-separated-implies-functionally-hausdorff.md). It is [second countable](../cantor-spike/second-countable.md) and [semiregular](../cantor-spike/semiregular.md), but it is not [regular](../cantor-spike/regular.md) and not [countably metacompact](../cantor-spike/countably-metacompact.md). So $G(X)$ is [functionally Hausdorff](../../theorems/dense-graph-hausdorff-separation.md), [second countable](../../theorems/dense-graph-countable-base.md) and [semiregular](../../theorems/dense-graph-regularity.md), but not [regular](../../theorems/dense-graph-regularity.md) or [countably metacompact](../../theorems/dense-graph-refinements.md).

The space $G(X)$ is [connected and locally connected](../../theorems/dense-graph-connected.md). It is [not pseudocompact](../../theorems/dense-graph-unbounded-functions.md).
