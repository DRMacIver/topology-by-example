---
name: Bernstein graph over the continuum Cantor cube
construction:
  operator: bernstein-graph
  args: [cantor-cube-continuum]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseBernsteinGraph.onDense TopologyByExample.CantorCubeContinuum.Space"
  module: TopologyByExample.Theorems.DenseBernsteinGraph
forms:
  subject: the Bernstein graph over the continuum Cantor cube
---
## Definition

Take the [graph with Bernstein edges](../../operators/bernstein-graph.md)
over the [Cantor cube of weight $\mathfrak c$](../cantor-cube-continuum/index.md).

## Description

The closed vertex set prevents countable tightness.
The graph is [connected and locally connected](../../theorems/bernstein-graph-connected.md),
and [all paths are constant](../../theorems/bernstein-graph-paths.md).
