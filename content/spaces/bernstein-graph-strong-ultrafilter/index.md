---
name: Graph with Bernstein edges over the strong ultrafilter topology
construction:
  operator: bernstein-graph
  args: [strong-ultrafilter]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseBernsteinGraph.onDense TopologyByExample.StrongUltrafilter"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with Bernstein edges over the strong ultrafilter topology
---
## Definition

Let $X$ be the [strong ultrafilter topology](../strong-ultrafilter/index.md). The space is the [graph with Bernstein edges](../../operators/bernstein-graph.md) $G_B(X)$.

## Description

The space $X$ is [totally separated](../strong-ultrafilter/totally-separated.md) and hence [functionally Hausdorff](../../theorems/totally-separated-implies-functionally-hausdorff.md). It is [countably metacompact](../strong-ultrafilter/countably-metacompact.md), but it is not [semiregular](../strong-ultrafilter/semiregular.md), and hence [not regular](../../theorems/regular-implies-semiregular.md). So $G_B(X)$ is [functionally Hausdorff](../../theorems/bernstein-graph-hausdorff-separation.md) and [countably metacompact](../../theorems/bernstein-graph-refinements.md), but not [regular](../../theorems/bernstein-graph-regularity.md). In fact it is [not semiregular](semiregular.md).

The space $G_B(X)$ is [connected and locally connected](../../theorems/bernstein-graph-connected.md). It is [not pseudocompact](../../theorems/bernstein-graph-unbounded-functions.md).
