---
name: "Graph with pathless edges over the space of words in the layered Moore space"
construction:
  operator: pathless-graph
  args: [moore-words]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PathlessGraph.onDense TopologyByExample.MooreWords.Words"
  module: TopologyByExample.Theorems.PathlessGraph
forms:
  subject: "the graph with pathless edges over the space of words in the layered Moore space"
---
## Definition

Let $X$ be the [space of words in the layered Moore space](../moore-words/index.md). The space is the [graph with pathless edges](../../operators/pathless-graph.md) $P_G(X)$ over $X$. Its vertices are the points of $X$. Each ordered pair of distinct points of a chosen dense subset of $X$ is joined by countably many copies of the [sine continuum network](../sine-continuum-network/index.md).

## Description

The graph is [connected and locally connected](../../theorems/pathless-graph-connected.md), but it is [totally path disconnected](../../theorems/pathless-graph-paths.md): every path in it is constant. It is also [regular](../../theorems/pathless-graph-separation.md) and [first countable](../../theorems/pathless-graph-sequences.md), but [not functionally Hausdorff](../../theorems/pathless-graph-hausdorff-separation.md).

The space $X$ is [a Moore space](../moore-words/moore-space.md). So it is [regular and Hausdorff](../../theorems/moore-space-implies-regular-hausdorff.md), and it is [developable](../../theorems/moore-space-implies-developable.md), hence [first countable](../../theorems/developable-implies-first-countable.md). It is [totally path disconnected](../moore-words/totally-path-disconnected.md) and [not functionally Hausdorff](../moore-words/functionally-hausdorff.md). It has [cardinality $\mathfrak c$](../moore-words/cardinality-c.md), and so does [the graph](../../theorems/pathless-graph-cardinality.md).

The graph is [metacompact but not countably paracompact](../../theorems/pathless-graph-refinements.md), because $X$ is [metacompact](../moore-words/metacompact.md) and [not countably paracompact](../moore-words/countably-paracompact.md). On the other hand, $X$ is [pseudocompact](../moore-words/pseudocompact.md) and [of second category](../moore-words/second-category.md), while the graph is [not pseudocompact](../../theorems/pathless-graph-unbounded-functions.md) and is [meagre](../../theorems/pathless-graph-edges.md).
