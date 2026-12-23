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

The space $X$ is [$T_1$](../half-vaughan-chain/t1.md), [regular](../half-vaughan-chain/regular.md) and [first countable](../half-vaughan-chain/first-countable.md), but it is not [completely regular](../half-vaughan-chain/completely-regular.md). So $G(X)$ is [regular](../../theorems/dense-graph-separation.md) and [first countable](../../theorems/dense-graph-sequences.md), but not [completely regular](../../theorems/dense-graph-regularity.md).

The space $G(X)$ is [connected and locally connected](../../theorems/dense-graph-connected.md). It is [not pseudocompact](../../theorems/dense-graph-unbounded-functions.md).
