---
name: Graph with pathless edges over the upper half of the Jones chain of the Franklin–Rajagopalan plank
construction:
  operator: pathless-graph
  args: [half-franklin-rajagopalan-chain]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PathlessGraph.onDense TopologyByExample.HalfFranklinRajagopalanChain"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with pathless edges over the upper half of the Jones chain of the Franklin–Rajagopalan plank
---
## Definition

Let $X$ be the [upper half of the Jones chain of the Franklin–Rajagopalan plank](../half-franklin-rajagopalan-chain/index.md). The space is the [graph with pathless edges](../../operators/pathless-graph.md) $P_G(X)$.

## Description

The space $X$ is [$T_1$](../half-franklin-rajagopalan-chain/t1.md) and [regular](../half-franklin-rajagopalan-chain/regular.md), but it is not [completely regular](../half-franklin-rajagopalan-chain/completely-regular.md). So $P_G(X)$ is [regular](../../theorems/pathless-graph-separation.md), but not [completely regular](../../theorems/pathless-graph-regularity.md).

The space $P_G(X)$ is [connected and locally connected](../../theorems/pathless-graph-connected.md). It is [not pseudocompact](../../theorems/pathless-graph-unbounded-functions.md).
