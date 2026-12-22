---
name: Graph on a dense set in the upper half of the Jones chain of Vaughan's space
construction:
  operator: dense-graph
  args: [half-vaughan-chain]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseGraph.onDense TopologyByExample.HalfVaughanChain"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph on a dense set in the upper half of the Jones chain of Vaughan's space
---
## Definition

Let $X$ be the [upper half of the Jones chain of Vaughan's space](../half-vaughan-chain/index.md). The space is the [graph on a dense set](../../operators/dense-graph.md) $G(X)$.

## Description

The space $X$ is [regular](../half-vaughan-chain/regular.md) and [first countable](../half-vaughan-chain/first-countable.md), but not [completely regular](../half-vaughan-chain/completely-regular.md). The same holds for $G(X)$, by the results on [separation](../../theorems/dense-graph-separation.md), [convergence](../../theorems/dense-graph-sequences.md) and [regularity](../../theorems/dense-graph-regularity.md) in such graphs. The space $G(X)$ is [connected and locally connected](../../theorems/dense-graph-connected.md). It is [not pseudocompact](../../theorems/dense-graph-unbounded-functions.md).
