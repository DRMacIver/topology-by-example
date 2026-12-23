---
name: "Graph on a dense set in the space of two sheets over a Hausdorff gap with one apex"
construction:
  operator: dense-graph
  args: [gap-sheets-one-apex]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseGraph.onDense (TopologyByExample.GapSheets {true})"
  module: TopologyByExample.Spaces.GapSheetGraphs
forms:
  subject: "the graph on a dense set in the space of two sheets over a Hausdorff gap with one apex"
---
## Definition

Let $X$ be the space of [two sheets over a Hausdorff gap with one apex](../gap-sheets-one-apex/index.md). The space is the [graph on a dense set](../../operators/dense-graph.md) $G(X)$.

## Description

The space is [connected and locally connected](../../theorems/dense-graph-connected.md). Since $X$ is [Fréchet–Urysohn](../gap-sheets-one-apex/frechet-urysohn.md), the space $G(X)$ is [locally path connected](../../theorems/dense-graph-local-paths.md), and so it is [path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md). It is of [second category](../../theorems/dense-graph-edges.md) and [not pseudocompact](../../theorems/dense-graph-unbounded-functions.md).

The space $X$ is [totally separated](../gap-sheets-one-apex/totally-separated.md), hence [functionally Hausdorff](../../theorems/totally-separated-implies-functionally-hausdorff.md), and it is [semiregular](../gap-sheets-one-apex/semiregular.md) but [not regular](../gap-sheets-one-apex/regular.md). So $G(X)$ is [functionally Hausdorff](../../theorems/dense-graph-hausdorff-separation.md), and it is [semiregular but not regular](../../theorems/dense-graph-regularity.md).

Since $X$ is [countably paracompact](../gap-sheets-one-apex/countably-paracompact.md), [so is $G(X)$](../../theorems/dense-graph-refinements.md). The space $X$ is [separable](../gap-sheets-one-apex/separable.md). As a Fréchet–Urysohn space it is [sequential](../../theorems/frechet-urysohn-implies-sequential.md), and so it has [countable tightness](../../theorems/sequential-implies-countable-tightness.md). Hence $G(X)$ is [separable](../../theorems/dense-graph-covering.md) and has [countable tightness](../../theorems/dense-graph-sequences.md).
