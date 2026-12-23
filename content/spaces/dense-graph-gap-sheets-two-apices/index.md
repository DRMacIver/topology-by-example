---
name: "Graph on a dense set in the space of two sheets over a Hausdorff gap with two apices"
construction:
  operator: dense-graph
  args: [gap-sheets-two-apices]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseGraph.onDense (TopologyByExample.GapSheets Set.univ)"
  module: TopologyByExample.Spaces.GapSheetGraphs
forms:
  subject: "the graph on a dense set in the space of two sheets over a Hausdorff gap with two apices"
---
## Definition

Let $X$ be the space of [two sheets over a Hausdorff gap with two apices](../gap-sheets-two-apices/index.md). The space is the [graph on a dense set](../../operators/dense-graph.md) $G(X)$.

## Description

The space is [connected and locally connected](../../theorems/dense-graph-connected.md). Since $X$ is [Fréchet–Urysohn](../gap-sheets-two-apices/frechet-urysohn.md), the space $G(X)$ is [locally path connected](../../theorems/dense-graph-local-paths.md), and so it is [path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md). It is of [second category](../../theorems/dense-graph-edges.md) and [not pseudocompact](../../theorems/dense-graph-unbounded-functions.md).

The space $X$ is [Hausdorff](../gap-sheets-two-apices/t2.md) and [semiregular](../gap-sheets-two-apices/semiregular.md), but it is [not Urysohn](../gap-sheets-two-apices/urysohn.md). So $G(X)$ is [Hausdorff but not Urysohn](../../theorems/dense-graph-hausdorff-separation.md), and it is [semiregular](../../theorems/dense-graph-regularity.md).

Since $X$ is [countably paracompact](../gap-sheets-two-apices/countably-paracompact.md), [so is $G(X)$](../../theorems/dense-graph-refinements.md). The space $X$ is [separable](../gap-sheets-two-apices/separable.md). As a Fréchet–Urysohn space it is [sequential](../../theorems/frechet-urysohn-implies-sequential.md), and so it has [countable tightness](../../theorems/sequential-implies-countable-tightness.md). Hence $G(X)$ is [separable](../../theorems/dense-graph-covering.md) and has [countable tightness](../../theorems/dense-graph-sequences.md).
