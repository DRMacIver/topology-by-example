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

The space $X$ is [second countable](../deleted-sequence-of-intervals/second-countable.md), but not [regular](../../properties/regular.md). The same holds for $G(X)$, by the results on [countable bases](../../theorems/dense-graph-countable-base.md) and [regularity](../../theorems/dense-graph-regularity.md) in such graphs. The space $G(X)$ is [connected and locally connected](../../theorems/dense-graph-connected.md). It is [not pseudocompact](../../theorems/dense-graph-unbounded-functions.md).
