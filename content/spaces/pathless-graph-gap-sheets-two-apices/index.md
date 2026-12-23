---
name: "Graph with pathless edges over the space of two sheets over a Hausdorff gap with two apices"
construction:
  operator: pathless-graph
  args: [gap-sheets-two-apices]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PathlessGraph.onDense (TopologyByExample.GapSheets Set.univ)"
  module: TopologyByExample.Spaces.GapSheetGraphs
forms:
  subject: "the graph with pathless edges over the space of two sheets over a Hausdorff gap with two apices"
---
## Definition

Let $X$ be the space of [two sheets over a Hausdorff gap with two apices](../gap-sheets-two-apices/index.md). The space is the [graph with pathless edges](../../operators/pathless-graph.md) $P_G(X)$.

## Description

The space is [connected and locally connected](../../theorems/pathless-graph-connected.md), but it is [neither path connected nor locally path connected](../../theorems/pathless-graph-edges.md). It is [not pseudocompact](../../theorems/pathless-graph-unbounded-functions.md).

The space $X$ is [Hausdorff](../gap-sheets-two-apices/t2.md) and [semiregular](../gap-sheets-two-apices/semiregular.md), but it is [not Urysohn](../gap-sheets-two-apices/urysohn.md). So $P_G(X)$ is [Hausdorff but not Urysohn](../../theorems/pathless-graph-hausdorff-separation.md), and it is [semiregular](../../theorems/pathless-graph-regularity.md).

Since $X$ is [countably paracompact](../gap-sheets-two-apices/countably-paracompact.md), [so is $P_G(X)$](../../theorems/pathless-graph-refinements.md). The space $X$ is [separable](../gap-sheets-two-apices/separable.md) and [Fréchet–Urysohn](../gap-sheets-two-apices/frechet-urysohn.md), hence [sequential](../../theorems/frechet-urysohn-implies-sequential.md), and [sequential spaces have countable tightness](../../theorems/sequential-implies-countable-tightness.md). So $P_G(X)$ is [separable](../../theorems/pathless-graph-covering.md) and has [countable tightness](../../theorems/pathless-graph-sequences.md).
