---
name: Graph with Bernstein edges over the stratified product of the Cantor set and an interval
construction:
  operator: bernstein-graph
  args: [stratified-strip]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseBernsteinGraph.onDense TopologyByExample.StratifiedStrip.Space"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with Bernstein edges over the stratified product of the Cantor set and an interval
---
## Definition

Let $X$ be the [stratified product of the Cantor set and an interval](../stratified-strip/index.md). The space is the [graph with Bernstein edges](../../operators/bernstein-graph.md) $G_B(X)$.

## Description

The space $X$ is [second countable](../stratified-strip/second-countable.md), [functionally Hausdorff](../stratified-strip/functionally-hausdorff.md) and [metacompact](../stratified-strip/metacompact.md), but not [regular](../../properties/regular.md). The same holds for $G_B(X)$, by the results on [countable bases](../../theorems/bernstein-graph-countable-base.md), [separation of points](../../theorems/bernstein-graph-hausdorff-separation.md), [refinements](../../theorems/bernstein-graph-refinements.md) and [regularity](../../theorems/bernstein-graph-regularity.md) in such graphs. The space $G_B(X)$ is [connected and locally connected](../../theorems/bernstein-graph-connected.md). It is [not pseudocompact](../../theorems/bernstein-graph-unbounded-functions.md).
