---
name: "Graph on a dense set in Pol's space"
construction:
  operator: dense-graph
  args: [pol-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseGraph.onDense TopologyByExample.Pol.Space"
  module: TopologyByExample.Spaces.MixedOperatorSpaces
forms:
  subject: "the graph on a dense set in Pol's space"
---
## Definition

Let $X$ be [Pol's space](../pol-space/index.md). The space is the [graph on a dense set](../../operators/dense-graph.md) $G(X)$ over $X$.

## Description

The space $X$ is [perfectly normal](../pol-space/perfectly-normal-t1.md). It is [submetrizable](../pol-space/submetrizable.md), hence it has [a $G_\delta$-diagonal](../../theorems/submetrizable-implies-gdelta-diagonal.md), and it is [locally metrizable](../pol-space/locally-metrizable.md), hence [first countable](../../theorems/locally-metrizable-implies-first-countable.md). So the graph is [perfectly normal](../../theorems/dense-graph-perfectly-normal-gdelta-diagonal.md) and [first countable](../../theorems/dense-graph-sequences.md). The space $X$ is [countably paracompact](../../theorems/perfectly-normal-implies-countably-paracompact.md) but [not meta-Lindelöf](../pol-space/meta-lindelof.md), hence [not metacompact](../../theorems/metacompact-implies-meta-lindelof.md), and the same holds for the graph, which is [countably paracompact](../../theorems/dense-graph-refinements.md) but [not metacompact](../../theorems/dense-graph-refinements.md). The graph does [not satisfy the countable chain condition](../../theorems/dense-graph-not-separable.md), since $X$ is not separable: it is [not weakly Lindelöf](../pol-space/weakly-lindelof.md), but [separable spaces satisfy the countable chain condition](../../theorems/separable-implies-countable-chain-condition.md) and [spaces with this condition are weakly Lindelöf](../../theorems/countable-chain-condition-implies-weakly-lindelof.md). The graph has [cardinality $\mathfrak c$](../../theorems/dense-graph-cardinality.md), as [$X$ has](../pol-space/cardinality-c.md).

The space $X$ is [totally disconnected](../pol-space/totally-disconnected.md), whereas the graph is [Hausdorff](../../theorems/dense-graph-hausdorff-separation.md), [connected](../../theorems/dense-graph-connected.md) and, as $X$ is first countable, [locally path connected](../../theorems/dense-graph-local-paths.md). So it is [path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md), and even [injectively path connected](../../theorems/hausdorff-path-connected-implies-injectively-path-connected.md) and [locally injectively path connected](../../theorems/hausdorff-locally-path-connected-implies-locally-injectively-path-connected.md). The graph is [not a countable union of nowhere dense sets](../../theorems/dense-graph-edges.md).
