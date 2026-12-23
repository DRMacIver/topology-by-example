---
name: "Graph with pathless edges over the layered topology over a dense subspace of the absolute of the Cantor set, with the order given by a bottom element with two binary trees above it"
construction:
  operator: pathless-graph
  args: [layered-separated-separable-rooted-trees]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PathlessGraph.onDense (TopologyByExample.Layered (TopologyByExample.LayerBases.SmallBase.layer TopologyByExample.LayerBases.CantorAbsolute (TopologyByExample.Hanging TopologyByExample.Fork TopologyByExample.BinaryTree)))"
  module: TopologyByExample.Theorems.PathlessGraph
forms:
  subject: "the graph with pathless edges over the layered topology over a dense subspace of the absolute of the Cantor set, with the order given by a bottom element with two binary trees above it"
---
## Definition

Let $X$ be the [layered topology over a dense subspace of the absolute of the Cantor set, with the order given by a bottom element with two binary trees above it](../layered-separated-separable-rooted-trees/index.md). The space is the [graph with pathless edges](../../operators/pathless-graph.md) $P_G(X)$ over $X$.

## Description

The space $X$ is [totally separated](../../families/layered-topologies/values/totally-separated.md) and [countably compact](../../families/layered-topologies/values/countably-compact.md), and the graph has neither property. The graph is [connected](../../theorems/pathless-graph-connected.md) and [locally connected](../../theorems/pathless-graph-connected.md), and it is [not pseudocompact](../../theorems/pathless-graph-unbounded-functions.md). Every path in it is constant, because $X$ is [totally path disconnected](../../theorems/totally-disconnected-implies-totally-path-disconnected.md) and the [graph inherits this](../../theorems/pathless-graph-paths.md). The graph is [a countable union of nowhere dense sets](../../theorems/pathless-graph-edges.md).

Other properties of $X$ remain. It is [functionally Hausdorff](../../families/layered-topologies/values/functionally-hausdorff.md) and [semiregular](../../families/layered-topologies/values/semiregular.md) but [not regular](../../families/layered-topologies/values/regular.md), and the graph is again [functionally Hausdorff](../../theorems/pathless-graph-hausdorff-separation.md) and [semiregular](../../theorems/pathless-graph-regularity.md) but [not regular](../../theorems/pathless-graph-regularity.md). The space $X$ is [separable](../../families/layered-topologies/values/separable.md) but [not countably tight](../../families/layered-topologies/values/countable-tightness.md), and it is [countably paracompact](../../theorems/countably-compact-implies-countably-paracompact.md) but [not metacompact](../../families/layered-topologies/values/metacompact.md). The graph is [separable](../../theorems/pathless-graph-covering.md) but [not countably tight](../../theorems/pathless-graph-sequences.md), and [countably paracompact](../../theorems/pathless-graph-refinements.md) but [not metacompact](../../theorems/pathless-graph-refinements.md).
