---
name: Graph with Bernstein edges over the Jones chain of Vaughan's space
construction:
  operator: bernstein-graph
  args: [vaughan-chain]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseBernsteinGraph.onDense TopologyByExample.VaughanChain"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with Bernstein edges over the Jones chain of Vaughan's space
---
## Definition

Let $X$ be the [Jones chain of Vaughan's space](../vaughan-chain/index.md). The space is the [graph with Bernstein edges](../../operators/bernstein-graph.md) $G_B(X)$.

## Description

The space $X$ is [$T_1$](../vaughan-chain/t1.md), [regular](../vaughan-chain/regular.md) and [first countable](../vaughan-chain/first-countable.md), but it is not [functionally Hausdorff](../vaughan-chain/functionally-hausdorff.md). So $G_B(X)$ is [regular](../../theorems/bernstein-graph-separation.md) and [first countable](../../theorems/bernstein-graph-sequences.md), but not [functionally Hausdorff](../../theorems/bernstein-graph-hausdorff-separation.md).

The space $G_B(X)$ is [connected and locally connected](../../theorems/bernstein-graph-connected.md). It is [not pseudocompact](../../theorems/bernstein-graph-unbounded-functions.md).
