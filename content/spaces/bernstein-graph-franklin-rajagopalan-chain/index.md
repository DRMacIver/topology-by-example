---
name: Graph with Bernstein edges over the Jones chain of the Franklin–Rajagopalan plank
construction:
  operator: bernstein-graph
  args: [franklin-rajagopalan-chain]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseBernsteinGraph.onDense TopologyByExample.FranklinRajagopalanChain"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with Bernstein edges over the Jones chain of the Franklin–Rajagopalan plank
---
## Definition

Let $X$ be the [Jones chain of the Franklin–Rajagopalan plank](../franklin-rajagopalan-chain/index.md). The space is the [graph with Bernstein edges](../../operators/bernstein-graph.md) $G_B(X)$.

## Description

The space $X$ is [$T_1$](../franklin-rajagopalan-chain/t1.md) and [regular](../franklin-rajagopalan-chain/regular.md), but it is not [functionally Hausdorff](../franklin-rajagopalan-chain/functionally-hausdorff.md). So $G_B(X)$ is [regular](../../theorems/bernstein-graph-separation.md), but not [functionally Hausdorff](../../theorems/bernstein-graph-hausdorff-separation.md).

The space $G_B(X)$ is [connected and locally connected](../../theorems/bernstein-graph-connected.md). It is [not pseudocompact](../../theorems/bernstein-graph-unbounded-functions.md).
