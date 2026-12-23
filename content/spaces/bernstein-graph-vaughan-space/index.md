---
name: "Graph with Bernstein edges over Vaughan's space"
construction:
  operator: bernstein-graph
  args: [vaughan-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseBernsteinGraph.onDense TopologyByExample.VaughanSpace"
  module: TopologyByExample.Theorems.DenseBernsteinGraph
forms:
  subject: "the graph with Bernstein edges over Vaughan's space"
---
## Definition

Let $V$ be [Vaughan's space](../vaughan-space/index.md). The space is the [graph with Bernstein edges](../../operators/bernstein-graph.md) $G_B(V)$.

## Description

The space $V$ is [zero-dimensional](../vaughan-space/zero-dimensional.md) and [T₀](../vaughan-space/t0.md), hence [completely regular](../../theorems/zero-dimensional-implies-completely-regular.md) and [functionally Hausdorff](../../theorems/completely-regular-t0-implies-functionally-hausdorff.md), in particular Hausdorff. It is [first countable](../vaughan-space/first-countable.md) but [not normal](../vaughan-space/normal.md). So $G_B(V)$ is [completely regular](../../theorems/bernstein-graph-regularity.md) and [first countable](../../theorems/bernstein-graph-sequences.md), but [not normal](../../theorems/bernstein-graph-normality.md).

The space $V$ is [ω-bounded](../vaughan-space/omega-bounded.md), hence [countably compact](../../theorems/omega-bounded-implies-countably-compact.md) and [countably paracompact](../../theorems/countably-compact-implies-countably-paracompact.md). So $G_B(V)$ is [countably paracompact](../../theorems/bernstein-graph-refinements.md), although it is [not pseudocompact](../../theorems/bernstein-graph-unbounded-functions.md).

The space $G_B(V)$ is [connected and locally connected](../../theorems/bernstein-graph-connected.md). It is [neither path connected nor of second category](../../theorems/bernstein-graph-edges.md).
