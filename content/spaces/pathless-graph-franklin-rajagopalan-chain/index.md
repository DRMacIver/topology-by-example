---
name: Graph with pathless edges over the Jones chain of the Franklin–Rajagopalan plank
construction:
  operator: pathless-graph
  args: [franklin-rajagopalan-chain]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PathlessGraph.onDense TopologyByExample.FranklinRajagopalanChain"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with pathless edges over the Jones chain of the Franklin–Rajagopalan plank
---
## Definition

Let $X$ be the [Jones chain of the Franklin–Rajagopalan plank](../franklin-rajagopalan-chain/index.md). The space is the [graph with pathless edges](../../operators/pathless-graph.md) $P_G(X)$.

## Description

The space $X$ is [$T_1$](../franklin-rajagopalan-chain/t1.md) and [regular](../franklin-rajagopalan-chain/regular.md), but it is not [functionally Hausdorff](../franklin-rajagopalan-chain/functionally-hausdorff.md). So $P_G(X)$ is [regular](../../theorems/pathless-graph-separation.md), but not [functionally Hausdorff](../../theorems/pathless-graph-hausdorff-separation.md).

The space $P_G(X)$ is [connected and locally connected](../../theorems/pathless-graph-connected.md). It is [not pseudocompact](../../theorems/pathless-graph-unbounded-functions.md).
