---
name: Graph with pathless edges over the Jones chain of Vaughan's space
construction:
  operator: pathless-graph
  args: [vaughan-chain]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PathlessGraph.onDense TopologyByExample.VaughanChain"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with pathless edges over the Jones chain of Vaughan's space
---
## Definition

Let $X$ be the [Jones chain of Vaughan's space](../vaughan-chain/index.md). The space is the [graph with pathless edges](../../operators/pathless-graph.md) $P_G(X)$.

## Description

The space $X$ is [$T_1$](../vaughan-chain/t1.md), [regular](../vaughan-chain/regular.md) and [first countable](../vaughan-chain/first-countable.md), but it is not [functionally Hausdorff](../vaughan-chain/functionally-hausdorff.md). So $P_G(X)$ is [regular](../../theorems/pathless-graph-separation.md) and [first countable](../../theorems/pathless-graph-sequences.md), but not [functionally Hausdorff](../../theorems/pathless-graph-hausdorff-separation.md).

The space $P_G(X)$ is [connected and locally connected](../../theorems/pathless-graph-connected.md). It is [not pseudocompact](../../theorems/pathless-graph-unbounded-functions.md).
