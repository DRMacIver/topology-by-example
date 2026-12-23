---
name: "Graph with pathless edges over Pol's space"
construction:
  operator: pathless-graph
  args: [pol-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PathlessGraph.onDense TopologyByExample.Pol.Space"
  module: TopologyByExample.Spaces.MixedOperatorSpaces
forms:
  subject: "the graph with pathless edges over Pol's space"
---
## Definition

Let $X$ be [Pol's space](../pol-space/index.md). The space is the [graph with pathless edges](../../operators/pathless-graph.md) $P_G(X)$ over $X$.

## Description

The space $X$ is [perfectly normal](../pol-space/perfectly-normal-t1.md). It is [submetrizable](../pol-space/submetrizable.md), hence it has [a $G_\delta$-diagonal](../../theorems/submetrizable-implies-gdelta-diagonal.md), and it is [locally metrizable](../pol-space/locally-metrizable.md), hence [first countable](../../theorems/locally-metrizable-implies-first-countable.md). So the graph is [perfectly normal](../../theorems/pathless-graph-perfectly-normal-gdelta-diagonal.md) and [first countable](../../theorems/pathless-graph-sequences.md). The space $X$ is [countably paracompact](../../theorems/perfectly-normal-implies-countably-paracompact.md) but [not meta-Lindelöf](../pol-space/meta-lindelof.md), hence [not metacompact](../../theorems/metacompact-implies-meta-lindelof.md), and the same holds for the graph, which is [countably paracompact](../../theorems/pathless-graph-refinements.md) but [not metacompact](../../theorems/pathless-graph-refinements.md). The graph does [not satisfy the countable chain condition](../../theorems/pathless-graph-not-separable.md), since $X$ is not separable: it is [not weakly Lindelöf](../pol-space/weakly-lindelof.md), but [separable spaces satisfy the countable chain condition](../../theorems/separable-implies-countable-chain-condition.md) and [spaces with this condition are weakly Lindelöf](../../theorems/countable-chain-condition-implies-weakly-lindelof.md). The graph has [cardinality $\mathfrak c$](../../theorems/pathless-graph-cardinality.md), as [$X$ has](../pol-space/cardinality-c.md).

The space $X$ is [totally disconnected](../pol-space/totally-disconnected.md), whereas the graph is [connected](../../theorems/pathless-graph-connected.md) and [locally connected](../../theorems/pathless-graph-connected.md). Every path in $X$ is [constant](../../theorems/totally-disconnected-implies-totally-path-disconnected.md), and so is [every path in the graph](../../theorems/pathless-graph-paths.md). The graph is [a countable union of nowhere dense sets](../../theorems/pathless-graph-edges.md).
