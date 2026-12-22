---
name: Graph on a dense set in the upper half of the Jones chain of the Franklin–Rajagopalan plank
construction:
  operator: dense-graph
  args: [half-franklin-rajagopalan-chain]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseGraph.onDense TopologyByExample.HalfFranklinRajagopalanChain"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph on a dense set in the upper half of the Jones chain of the Franklin–Rajagopalan plank
---
## Definition

Let $X$ be the [upper half of the Jones chain of the Franklin–Rajagopalan plank](../half-franklin-rajagopalan-chain/index.md). The space is the [graph on a dense set](../../operators/dense-graph.md) $G(X)$.

## Description

The space $X$ is [$T_1$](../half-franklin-rajagopalan-chain/t1.md) and [regular](../half-franklin-rajagopalan-chain/regular.md), but it is not [completely regular](../half-franklin-rajagopalan-chain/completely-regular.md). So $G(X)$ is [regular](../../theorems/dense-graph-separation.md), but not [completely regular](../../theorems/dense-graph-regularity.md).

The space $G(X)$ is [connected and locally connected](../../theorems/dense-graph-connected.md). It is [not pseudocompact](../../theorems/dense-graph-unbounded-functions.md).
