---
name: Graph with pathless edges over the countable space with two dense sets declared open
construction:
  operator: pathless-graph
  args: [twin-dense-countable-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PathlessGraph.onDense TopologyByExample.TwinCantor.CountableSpace"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with pathless edges over the countable space with two dense sets declared open
---
## Definition

Let $X$ be the [countable space with two dense sets declared open](../twin-dense-countable-space/index.md). The space is the [graph with pathless edges](../../operators/pathless-graph.md) $P_G(X)$.

## Description

The space $X$ is [totally separated](../twin-dense-countable-space/totally-separated.md) and hence [functionally Hausdorff](../../theorems/totally-separated-implies-functionally-hausdorff.md). It is [second countable](../twin-dense-countable-space/second-countable.md) and [metacompact](../twin-dense-countable-space/metacompact.md), but it is not [regular](../twin-dense-countable-space/regular.md). So $P_G(X)$ is [functionally Hausdorff](../../theorems/pathless-graph-hausdorff-separation.md), [second countable](../../theorems/pathless-graph-second-countable.md) and [metacompact](../../theorems/pathless-graph-refinements.md), but not [regular](../../theorems/pathless-graph-regularity.md).

The space $P_G(X)$ is [connected and locally connected](../../theorems/pathless-graph-connected.md). It is [not pseudocompact](../../theorems/pathless-graph-unbounded-functions.md).
