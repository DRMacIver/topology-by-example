---
name: Graph on a dense set in the Jones chain of the Franklin–Rajagopalan plank
construction:
  operator: dense-graph
  args: [franklin-rajagopalan-chain]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseGraph.onDense TopologyByExample.FranklinRajagopalanChain"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph on a dense set in the Jones chain of the Franklin–Rajagopalan plank
---
## Definition

Let $X$ be the [Jones chain of the Franklin–Rajagopalan plank](../franklin-rajagopalan-chain/index.md). The space is the [graph on a dense set](../../operators/dense-graph.md) $G(X)$.

## Description

The space $X$ is [$T_1$](../franklin-rajagopalan-chain/t1.md) and [regular](../franklin-rajagopalan-chain/regular.md), but it is not [functionally Hausdorff](../franklin-rajagopalan-chain/functionally-hausdorff.md). So $G(X)$ is [regular](../../theorems/dense-graph-separation.md), but not [functionally Hausdorff](../../theorems/dense-graph-hausdorff-separation.md).

The space $G(X)$ is [connected and locally connected](../../theorems/dense-graph-connected.md). It is [not pseudocompact](../../theorems/dense-graph-unbounded-functions.md).
