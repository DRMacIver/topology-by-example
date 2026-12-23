---
name: "Graph with pathless edges over the first uncountable ordinal"
construction:
  operator: pathless-graph
  args: [omega-one]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PathlessGraph.onDense TopologyByExample.OmegaOne"
  module: TopologyByExample.Theorems.PathlessGraph
forms:
  subject: "the graph with pathless edges over the first uncountable ordinal"
---
## Definition

Let $X$ be the [first uncountable ordinal](../omega-one/index.md) with its order topology. The space is the [graph with pathless edges](../../operators/pathless-graph.md) $P_G(X)$ over $X$. Its vertices are the points of $X$. Each ordered pair of distinct points of a chosen dense subset of $X$ is joined by countably many copies of the [sine continuum network](../sine-continuum-network/index.md).

## Description

The graph is [connected and locally connected](../../theorems/pathless-graph-connected.md), but it is [totally path disconnected](../../theorems/pathless-graph-paths.md): every path in it is constant. At the same time it is [first countable](../../theorems/pathless-graph-sequences.md), [completely normal](../../theorems/pathless-graph-normality.md) and [countably paracompact](../../theorems/pathless-graph-refinements.md).

The graph over any nonempty space is connected and locally connected. The other properties come from the ordinal. Being [linearly orderable](../omega-one/linearly-orderable.md), $X$ is [Hausdorff](../../theorems/linearly-orderable-implies-t2.md), [completely normal](../../theorems/linearly-orderable-implies-completely-normal.md) and [countably paracompact](../../theorems/linearly-orderable-implies-countably-paracompact.md). It is also [first countable](../omega-one/first-countable.md). It is [locally countable](../omega-one/locally-countable.md), and [locally countable Hausdorff spaces are totally path disconnected](../../theorems/t2-locally-countable-implies-totally-path-disconnected.md).

The graph is [not perfectly normal](../../theorems/pathless-graph-separation.md), because [$X$ is not](../omega-one/perfectly-normal.md). Since $X$ [does not satisfy the countable chain condition](../omega-one/countable-chain-condition.md), it is [not separable](../../theorems/separable-implies-countable-chain-condition.md), and so the graph [does not satisfy the countable chain condition](../../theorems/pathless-graph-not-separable.md). The edges make the graph [meagre](../../theorems/pathless-graph-edges.md) and [not pseudocompact](../../theorems/pathless-graph-unbounded-functions.md), although $X$ is [ω-bounded](../omega-one/omega-bounded.md).
