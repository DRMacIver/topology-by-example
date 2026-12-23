---
name: "Graph with pathless edges over Michael's subspace of Bing's Example G"
construction:
  operator: pathless-graph
  args: [michael-bing-subspace]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PathlessGraph.onDense TopologyByExample.BingExampleG.Michael"
  module: TopologyByExample.Theorems.PathlessGraph
forms:
  subject: "the graph with pathless edges over Michael's subspace of Bing's Example G"
---
## Definition

Let $X$ be [Michael's subspace of Bing's Example G](../michael-bing-subspace/index.md). The space is the [graph with pathless edges](../../operators/pathless-graph.md) $P_G(X)$ over $X$. Its vertices are the points of $X$. Each ordered pair of distinct points of a chosen dense subset of $X$ is joined by countably many copies of the [sine continuum network](../sine-continuum-network/index.md).

## Description

The graph is [connected and locally connected](../../theorems/pathless-graph-connected.md), [completely normal](../../theorems/pathless-graph-normality.md), and [metacompact and countably paracompact, but not paracompact](../../theorems/pathless-graph-refinements.md).

These covering properties hold for the graph exactly when they hold for $X$. The space $X$ is [perfectly normal](../michael-bing-subspace/perfectly-normal.md), hence [completely normal](../../theorems/perfectly-normal-implies-completely-normal.md) and [countably paracompact](../../theorems/perfectly-normal-implies-countably-paracompact.md), and it is [metacompact](../michael-bing-subspace/metacompact.md). It is [not fully T₄](../michael-bing-subspace/fully-t4.md), whereas [normal paracompact spaces are fully T₄](../../theorems/normal-paracompact-implies-fully-t4.md), so it is not paracompact.

The space $X$ is [submetrizable](../michael-bing-subspace/submetrizable.md), so it is Hausdorff, and it has [cardinality $2^{\mathfrak c}$](../michael-bing-subspace/cardinality-2-to-c.md). Therefore the graph is [meagre and not locally path connected](../../theorems/pathless-graph-edges.md), and it also has [cardinality $2^{\mathfrak c}$](../../theorems/pathless-graph-cardinality.md).

The graph [does not have countable tightness](../../theorems/pathless-graph-sequences.md), because [$X$ does not](../michael-bing-subspace/countable-tightness.md). Since $X$ [does not satisfy the countable chain condition](../michael-bing-subspace/countable-chain-condition.md), it is [not separable](../../theorems/separable-implies-countable-chain-condition.md), and so the graph [does not satisfy the countable chain condition](../../theorems/pathless-graph-not-separable.md) either.
