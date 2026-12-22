---
name: Graph with pathless edges over the strong ultrafilter topology
construction:
  operator: pathless-graph
  args: [strong-ultrafilter]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PathlessGraph.onDense TopologyByExample.StrongUltrafilter"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with pathless edges over the strong ultrafilter topology
---
## Definition

Let $X$ be the [strong ultrafilter topology](../strong-ultrafilter/index.md). The space is the [graph with pathless edges](../../operators/pathless-graph.md) $P_G(X)$.

## Description

The space $X$ is [totally separated](../strong-ultrafilter/totally-separated.md) and hence [functionally Hausdorff](../../theorems/totally-separated-implies-functionally-hausdorff.md). It is [countably metacompact](../strong-ultrafilter/countably-metacompact.md), but it is not [semiregular](../strong-ultrafilter/semiregular.md), and hence [not regular](../../theorems/regular-implies-semiregular.md). So $P_G(X)$ is [functionally Hausdorff](../../theorems/pathless-graph-hausdorff-separation.md) and [countably metacompact](../../theorems/pathless-graph-refinements.md), but not [regular](../../theorems/pathless-graph-regularity.md). In fact it is [not semiregular](semiregular.md).

The space $P_G(X)$ is [connected and locally connected](../../theorems/pathless-graph-connected.md). It is [not pseudocompact](../../theorems/pathless-graph-unbounded-functions.md).
