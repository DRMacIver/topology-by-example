---
name: Graph on a dense set in the deleted sequence of intervals topology
construction:
  operator: dense-graph
  args: [deleted-sequence-of-intervals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseGraph.onDense TopologyByExample.DeletedSequenceOfIntervals"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph on a dense set in the deleted sequence of intervals topology
---
## Definition

Let $X$ be the [deleted sequence of intervals topology](../deleted-sequence-of-intervals/index.md). The space is the [graph on a dense set](../../operators/dense-graph.md) $G(X)$.

## Description

The space $X$ is [submetrizable](../deleted-sequence-of-intervals/submetrizable.md) and hence [functionally Hausdorff](../../theorems/submetrizable-implies-functionally-hausdorff.md). It is [second countable](../deleted-sequence-of-intervals/second-countable.md), but it is [not regular](../deleted-sequence-of-intervals/index.md). So $G(X)$ is [functionally Hausdorff](../../theorems/dense-graph-hausdorff-separation.md) and [second countable](../../theorems/dense-graph-countable-base.md), but not [regular](../../theorems/dense-graph-regularity.md).

The space $G(X)$ is [connected and locally connected](../../theorems/dense-graph-connected.md). It is [not pseudocompact](../../theorems/dense-graph-unbounded-functions.md).
