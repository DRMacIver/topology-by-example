---
name: Graph with Bernstein edges over the upper half of the Jones chain of the Franklin–Rajagopalan plank
construction:
  operator: bernstein-graph
  args: [half-franklin-rajagopalan-chain]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DenseBernsteinGraph.onDense TopologyByExample.HalfFranklinRajagopalanChain"
  module: TopologyByExample.Spaces.DenseGraphs
forms:
  subject: the graph with Bernstein edges over the upper half of the Jones chain of the Franklin–Rajagopalan plank
---
## Definition

Let $X$ be the [upper half of the Jones chain of the Franklin–Rajagopalan plank](../half-franklin-rajagopalan-chain/index.md). The space is the [graph with Bernstein edges](../../operators/bernstein-graph.md) $G_B(X)$.

## Description

The space $X$ is [regular](../half-franklin-rajagopalan-chain/regular.md), but not [completely regular](../half-franklin-rajagopalan-chain/completely-regular.md). The same holds for $G_B(X)$, by the results on [separation](../../theorems/bernstein-graph-separation.md) and [regularity](../../theorems/bernstein-graph-regularity.md) in such graphs. The space $G_B(X)$ is [connected and locally connected](../../theorems/bernstein-graph-connected.md). It is [not pseudocompact](../../theorems/bernstein-graph-unbounded-functions.md).
