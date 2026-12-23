---
name: Graph on a dense set in the strong ultrafilter topology
construction:
  operator: dense-graph
  args: [strong-ultrafilter]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseGraph.onDense TopologyByExample.StrongUltrafilter"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph on a dense set in the strong ultrafilter topology
---
## Definition

Let $X$ be the [strong ultrafilter topology](../strong-ultrafilter/index.md). The space is the [graph on a dense set](../../operators/dense-graph.md) $G(X)$.

## Description

The space $X$ is [totally separated](../strong-ultrafilter/totally-separated.md) and hence [functionally Hausdorff](../../theorems/totally-separated-implies-functionally-hausdorff.md). It is [countably metacompact](../strong-ultrafilter/countably-metacompact.md), but it is not [semiregular](../strong-ultrafilter/semiregular.md), and hence [not regular](../../theorems/regular-implies-semiregular.md). So $G(X)$ is [functionally Hausdorff](../../theorems/dense-graph-hausdorff-separation.md) and [countably metacompact](../../theorems/dense-graph-refinements.md), but not [regular](../../theorems/dense-graph-regularity.md). In fact it is [not semiregular](semiregular.md).

The space $G(X)$ is [connected and locally connected](../../theorems/dense-graph-connected.md). It is [not pseudocompact](../../theorems/dense-graph-unbounded-functions.md).
