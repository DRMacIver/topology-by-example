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

The space $X$ is [functionally Hausdorff](../stratified-strip/functionally-hausdorff.md), [second countable](../stratified-strip/second-countable.md) and [metacompact](../stratified-strip/metacompact.md). So $G_B(X)$ is [functionally Hausdorff](../../theorems/bernstein-graph-hausdorff-separation.md), [second countable](../../theorems/bernstein-graph-countable-base.md) and [metacompact](../../theorems/bernstein-graph-refinements.md).

The space $G_B(X)$ is [connected and locally connected](../../theorems/bernstein-graph-connected.md). It is [not pseudocompact](../../theorems/bernstein-graph-unbounded-functions.md).
