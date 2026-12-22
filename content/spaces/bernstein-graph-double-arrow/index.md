---
name: Bernstein graph over the double arrow square
construction:
  operator: bernstein-graph
  args: [double-arrow-square]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseBernsteinGraph.onDense (TopologyByExample.DoubleArrow × TopologyByExample.DoubleArrow)"
  module: TopologyByExample.Theorems.DenseBernsteinGraph
forms:
  subject: the Bernstein graph over the double arrow square
---
## Definition

Take the [graph with Bernstein edges](../../operators/bernstein-graph.md)
over the [double arrow square](../double-arrow-square/index.md).

## Description

This graph is first countable, since its vertices form a first-countable space.
The graph is [connected and locally connected](../../theorems/bernstein-graph-connected.md),
and [all paths are constant](../../theorems/bernstein-graph-paths.md).
