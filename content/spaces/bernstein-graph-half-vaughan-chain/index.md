---
name: Graph with Bernstein edges over the upper half of the Jones chain of Vaughan's space
construction:
  operator: bernstein-graph
  args: [half-vaughan-chain]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseBernsteinGraph.onDense TopologyByExample.HalfVaughanChain"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with Bernstein edges over the upper half of the Jones chain of Vaughan's space
---
## Definition

Let $X$ be the [upper half of the Jones chain of Vaughan's space](../half-vaughan-chain/index.md). The space is the [graph with Bernstein edges](../../operators/bernstein-graph.md) $G_B(X)$.

## Description

The space $X$ is [$T_1$](../half-vaughan-chain/t1.md), [regular](../half-vaughan-chain/regular.md) and [first countable](../half-vaughan-chain/first-countable.md), but it is not [completely regular](../half-vaughan-chain/completely-regular.md). So $G_B(X)$ is [regular](../../theorems/bernstein-graph-separation.md) and [first countable](../../theorems/bernstein-graph-sequences.md), but not [completely regular](../../theorems/bernstein-graph-regularity.md).

The space $G_B(X)$ is [connected and locally connected](../../theorems/bernstein-graph-connected.md). It is [not pseudocompact](../../theorems/bernstein-graph-unbounded-functions.md).
